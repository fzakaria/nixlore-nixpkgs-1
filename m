From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 04 Nov 2024 08:12:39 +0000
Message-ID: <272838.c2454056195@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2454056195
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And for `nix-build --system aarch64-linux -A python312Packages.tensorflowWithCuda`
>
> ```
> INFO: Repository local_config_cuda instantiated at:
>   /build/source/WORKSPACE:84:14: in <toplevel>
>   /build/source/tensorflow/workspace2.bzl:1020:19: in workspace
>   /build/source/tensorflow/workspace2.bzl:105:19: in _tf_toolchains
> Repository rule cuda_configure defined at:
>   /build/source/third_party/gpus/cuda_configure.bzl:1490:33: in <toplevel>
> ERROR: An error occurred during the fetch of repository 'local_config_cuda':
> ...
> ERROR: @local_config_cuda//:enable_cuda :: Error loading option @local_config_cuda//:enable_cuda: Repository command failed
> /build/output/external/local_config_cuda/script.py:124: SyntaxWarning: invalid escape sequence '\s'
>   match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
> /build/output/external/local_config_cuda/script.py:263: SyntaxWarning: invalid escape sequence '\d'
>   pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
> /build/output/external/local_config_cuda/script.py:552: SyntaxWarning: invalid escape sequence '\w'
>   match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
> ```
Fixed the error related to Python 3.12 string syntax. I think it builds now. Please note that upstream tensorflow 2.14 doesn't support Python 3.12, so we might drop it if keeping it creates too much hassle.
