From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Wed, 25 Jun 2025 08:31:45 +0000
Message-ID: <327999.c3003873526@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-3003873526
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my `ipex-llm-inference-cpp-xpu.sh` to run the Docker image as a non-root user. It does not use docker, only proot, skopeo, and undocker.

In the current directory, it downloads the docker image (about 20 GB) on first use, and extracts the contents to the `rootfs` directory.

Hopefully this can be helpful!

Set `chmod +x ipex-llm-inference-cpp-xpu.sh` and run with `./ipex-llm-inference-cpp-xpu.sh`:

```
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p proot skopeo undocker
set -euo pipefail

if [ ! -d rootfs ]; then
  rm -f docker-image.tar
  skopeo --insecure-policy copy docker://docker.io/intelanalytics/ipex-llm-inference-cpp-xpu:latest docker-archive:docker-image.tar
  mkdir -p rootfs
  undocker docker-image.tar - | tar -x -C rootfs
  rm docker-image.tar
fi

# Setting up the environment
export PATH="/opt/intel/oneapi/vtune/2025.0/bin64:/opt/intel/oneapi/mpi/2021.14/bin:/opt/intel/oneapi/mkl/2025.0/bin:/opt/intel/oneapi/dpcpp-ct/2025.0/bin:/opt/intel/oneapi/dev-utilities/2025.0/bin:/opt/intel/oneapi/debugger/2025.0/opt/debugger/bin:/opt/intel/oneapi/compiler/2025.0/bin:/opt/intel/oneapi/advisor/2025.0/bin64:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$PATH"
export DEVICE="Arc"

# Launching the extracted Docker rootfs with proot
echo "For commands, see: https://github.com/intel/ipex-llm/blob/main/docker/llm/inference-cpp/README.md" 1>&2
echo "For example, start with:" 1>&2
echo "source ipex-llm-init --gpu --device $DEVICE" 1>&2
echo "sycl-ls" 1>&2
echo "bash start-ollama.sh"  1>&2
proot -R ./rootfs -w /llm/scripts /bin/bash
```
