From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 15 Jan 2024 23:13:18 +0000
Message-ID: <272838.c1892860702@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1892860702
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few bazel/tf issues on darwin next:
>
> The build runs on python3.11 at this point, but I get:
>
> ```
> DEBUG: /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/tensorflow/tools/toolchains/python/python_repo.bzl:21:14: 
> TF_PYTHON_VERSION variable was not set correctly, using default version. 3.10 Python
> will be used.
> 
> To set Python version, run
> export TF_PYTHON_VERSION=3.9
> ```
>
> (`TF_PYTHON_VERSION = python.pythonVersion;` seems to solve it)
>
> There's also this, but I don't think it actually breaks anything:
>
> ```
> DEBUG: Rule 'python_aarch64-apple-darwin' indicated that a canonical reproducible form can be obtained by modifying arguments python_version = "3.11.6"
> DEBUG: Repository python_aarch64-apple-darwin instantiated at:
>   /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/source/WORKSPACE:35:27: in <toplevel>
>   /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/repositories.bzl:506:26: in python_register_toolchains
> Repository rule python_repository defined at:
>   /private/tmp/nix-build-tensorflow-2.14.0-deps.tar.gz.drv-0/output/external/rules_python/python/repositories.bzl:334:36: in <toplevel>
> ```
>
> ~And finally pypi_portpicker is not available:~ xcode-select is not found, because it's not in nativeBuildInputs.
>
> Adding `xcbuild` to `nativeBuildInputs` for `stdenv.isDarwin` seems to solve that and the result hash for darwin-aarch is `sha256-7SwkyRdeTveml70/JXOZ11pPA+4jkUbt+cLPvEj+YX0=`
>
> The fixup has issues with this: (which may also be the case on linux? but doesn't matter on darwin, because there's no elf)
>
> ```
> post-installation fixup
> checking for references to /private/tmp/nix-build-llvm-raw-tensorflow-2.14.0.drv-0/ in /nix/store/69l84c51cw9xsmpy3pfqpyfnfd4lhidw-llvm-raw-tensorflow-2.14.0...
> /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
> ```
The Python versioning related messages can probably be disregarded. It was necessary to use `nixpkgs`' Python instead of the one pulled in by `tensorflow` because the latter can lead to runtime linkage errors together with libraries linked against `nixpkgs`' runtime. Anyway, good if we can silence the warning.
