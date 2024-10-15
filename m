From: "Raikiri" <Raikiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Occasionally cuda stops working
Date: Tue, 15 Oct 2024 11:37:19 +0000
Message-ID: <348769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348769
X-GitHub-Login: Raikiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have  nix-shell with `pytorch` installed in the following way:
```cpp
  buildInputs = with pkgs; [
    python311
    python311Packages.pip
    python311Packages.pytorch-bin
    stdenv.cc.cc.lib
    pam
  ];


  shellHook = ''
        # Tells pip to put packages into $PIP_PREFIX instead of the usual locations.
        # See https://pip.pypa.io/en/stable/user_guide/#environment-variables.
        export PIP_PREFIX=$(pwd)/_build/pip_packages
        export PYTHONPATH="$PIP_PREFIX/${pkgs.python311.sitePackages}:$PYTHONPATH"
        export PATH="$PIP_PREFIX/bin:$PATH"
        export CUDA_PATH=${pkgs.cudatoolkit}
        LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH
        echo path $CUDA_PATH
        unset SOURCE_DATE_EPOCH
  '';
```
Occasionally, especially after waking the laptop up from sleep, running `python`
```python
> import torch; torch.cuda.is_available()
```
Results in this:
```
pip_packages/lib/python3.11/site-packages/torch/cuda/__init__.py:128: UserWarning: CUDA initialization: CUDA unknown error - this may be due to an incorrectly set up environment, e.g. changing env variable CUDA_VISIBLE_DEVICES after program start. Setting the available devices to be zero. (Triggered internally at ../c10/cuda/CUDAFunctions.cpp:108.)
  return torch._C._cuda_getDeviceCount() > 0
False
```
When this happens, I see no way to bring my pytorch cuda support back except to reboot the machine. After rebooting it works for a while (the above call returns true) and then at some point (usually after days) it stops working again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the above nix shell
2. Use it for a while
3. Watch it break

### Expected behavior
I expect that if my torch works, it should keep working.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
[nix-shell:/run/media/alexander/BigLinuxData/AI]$ nix run -f "<nixpkgs>" cudaPackages.saxpy
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
Start
Runtime version: 12020
Driver version: 12040
Host memory initialized, copying to the device
CUDA error at cudaMalloc(&xDevice, N * sizeof(float)): unknown error
```
![image](https://github.com/user-attachments/assets/7571441f-c117-40dc-9918-e552e9bc44ca)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
path /nix/store/gdph9rnz9b46c73rm7d20hxkk3m394kq-cuda-merged-12.2
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.5480.6e6b3dd395c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348769
