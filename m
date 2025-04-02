From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Wed, 02 Apr 2025 19:50:25 +0000
Message-ID: <393885.c2773574932@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2773574932
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Linux:

`fairseq` is broken since a while ago, I posted https://github.com/NixOS/nixpkgs/pull/395501 to mark it broken and avoid false positives.

`tiny-cuda-nn` failed as follows:
```
Executing setupCUDAToolkitCompilers
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
^[[33mWARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.^[[0m^[[33m
^[[0mProcessing /build/source/bindings/torch
  Running command python setup.py egg_info
  Traceback (most recent call last):
    File "<string>", line 2, in <module>
    File "<pip-setuptools-caller>", line 34, in <module>
    File "/build/source/bindings/torch/setup.py", line 112, in <module>
      ext = CUDAExtension(
            ^^^^^^^^^^^^^^
    File "/nix/store/a2i6ia4r8sz3y60mhz0hsirw534csd74-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1078, in CUDAExtension
      library_dirs += library_paths(cuda=True)
                      ^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/a2i6ia4r8sz3y60mhz0hsirw534csd74-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1209, in library_paths
      if (not os.path.exists(_join_cuda_home(lib_dir)) and
                             ^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/a2i6ia4r8sz3y60mhz0hsirw534csd74-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2416, in _join_cuda_home
      raise OSError('CUDA_HOME environment variable is not set. '
  OSError: CUDA_HOME environment variable is not set. Please set it to your CUDA install root.
  Building PyTorch extension for tiny-cuda-nn version 1.6
  Obtained compute capabilities [60, 61, 70, 75, 80, 86, 89, 90, 100, 120] from environment variable TCNN_CUDA_ARCHITECTURES
  ^[[1;31merror^[[0m: ^[[1msubprocess-exited-with-error^[[0m

  ^[[31m×^[[0m ^[[32mpython setup.py egg_info^[[0m did not run successfully.
  ^[[31m│^[[0m exit code: ^[[1;36m1^[[0m
  ^[[31m╰─>^[[0m See above for output.

  ^[[1;35mnote^[[0m: This error originates from a subprocess, and is likely not a problem with pip.
  ^[[1;35mfull command^[[0m: ^[[34m/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python -c '^[[0m
```
