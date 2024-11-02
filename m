From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sat, 02 Nov 2024 15:48:12 +0000
Message-ID: <272838.c2453028416@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2453028416
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nix-build --system aarch64-linux -A python312Packages.tensorflow`
```console
error: build of '/nix/store/v8xlwfxq5yd0515rv6lhlbanhwgnw704-tensorflow-2.14.0-deps.tar.gz.drv' on 'ssh-ng://khadas' failed: error: hash mismatch in fixed-output derivation '/nix/store/v8xlwfxq5yd0515rv6lhlbanhwgnw704-tensorflow-2.14.0-deps.tar.gz.drv':
                specified: sha256-Vu4pk5J98zTHBzyLSHdaioqo64cnfCfRQHUX91wEbgM=
                   got:    sha256-x62qm084a06fvKxL4W8LL6iMBSWoBphAyRksvSk/bvk=
```
And for `nix-build --system aarch64-linux -A python312Packages.tensorflowWithCuda`
```console
INFO: Repository local_config_cuda instantiated at:
  /build/source/WORKSPACE:84:14: in <toplevel>
  /build/source/tensorflow/workspace2.bzl:1020:19: in workspace
  /build/source/tensorflow/workspace2.bzl:105:19: in _tf_toolchains
Repository rule cuda_configure defined at:
  /build/source/third_party/gpus/cuda_configure.bzl:1490:33: in <toplevel>
ERROR: An error occurred during the fetch of repository 'local_config_cuda':
...
ERROR: @local_config_cuda//:enable_cuda :: Error loading option @local_config_cuda//:enable_cuda: Repository command failed
/build/output/external/local_config_cuda/script.py:124: SyntaxWarning: invalid escape sequence '\s'
  match = re.match("\s*#\s*define %s\s+(\d+)" % name, line)
/build/output/external/local_config_cuda/script.py:263: SyntaxWarning: invalid escape sequence '\d'
  pattern = "Cuda compilation tools, release \d+\.\d+, V(\d+\.\d+\.\d+)"
/build/output/external/local_config_cuda/script.py:552: SyntaxWarning: invalid escape sequence '\w'
  match = re.match("^(/[^/ ]*)+/lib/\w+-linux-gnu/?$", os.environ[env_name])
```
