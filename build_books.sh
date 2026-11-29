#!/bin/bash
set -euo pipefail

if [ $# -ne 1 ]
then
    echo "::error the parameters error, please check!!!"
    exit 1
fi

ROOT_PATH=$1

BOOKS=('chaos-engineering'
'digital_video_concepts'
'temperature-of-the-idioms'
'monolith-to-microservices'
'discovery-the-unpredictable-risk'
'Kubernetes-in-Action-Second-Edition'
'LLM_in_Action'
'introduction_to_probability_and_statistics'
'Skills-Test-Specification'
'software-architecture-hard-parts-zh'
'long-qian-shi-san-ri')

mkdir -p "$ROOT_PATH/books"
cd "$ROOT_PATH/books"

for book in "${BOOKS[@]}"; do
    archive="$book.tar.gz"
    url="https://github.com/wangwei1237/$book/releases/latest/download/$archive"
    echo "Downloading $book"
    curl --fail --location --silent --show-error --retry 3 --output "$archive" "$url"
    tar -xzf "$archive"
done
