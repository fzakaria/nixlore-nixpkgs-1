From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia cdi container's glibc confilects with host glibc
Date: Sat, 31 Aug 2024 00:43:22 +0000
Message-ID: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
podman version 5.2.2
Could't run  cdi container with newer glibc such as
Arch opensuse/tumbleweed
(ubuntu works well)
### Steps To Reproduce
Steps to reproduce the behavior:
```  
podman run --rm -it --device=nvidia.com/gpu=all  opensuse/tumbleweed:latest
#NO output
```
```
podman run --rm -it --device=nvidia.com/gpu=all -p 8889:8889 rockylinux:9.0
/bin/bash: symbol lookup error: /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6: undefined symbol: _dl_audit_symbind_alt, version GLIBC_PRIVATE
```
dmesg output
```
[48907.300147] bash[84324]: segfault at 7ffff85cde90 ip 00007ffff85cde90 sp 00007ffff85aa1a8 error 7 likely on CPU 14 (core 7, socket 0)
[48907.301534] Code: 0f 77 5b 48 8d 05 10 e2 ff ff 48 8d 15 09 b2 ff ff 89 f9 81 3d 01 b2 ff ff ff ff ff 7f 48 0f 44 d0 b8 01 00 00 00 d3 e0 a9 93 <08> 00 00 75 27 a8 60 74 2b b8 00 09 3d 00 48 85 f6 74 0b 48 c7 06
[48907.302663] bash: bash: potentially unexpected fatal signal 11.
[48907.303402] CPU: 14 PID: 84324 Comm: bash Not tainted 6.6.36.3-microsoft-standard-WSL2 #3
[48907.304170] RIP: 0033:0x7ffff85cde90
[48907.304512] Code: 0f 77 5b 48 8d 05 10 e2 ff ff 48 8d 15 09 b2 ff ff 89 f9 81 3d 01 b2 ff ff ff ff ff 7f 48 0f 44 d0 b8 01 00 00 00 d3 e0 a9 93 <08> 00 00 75 27 a8 60 74 2b b8 00 09 3d 00 48 85 f6 74 0b 48 c7 06
[48907.306435] RSP: 002b:00007ffff85aa1a8 EFLAGS: 00010246
[48907.306954] RAX: 00007ffff85cde90 RBX: 00007ffff85aa328 RCX: 00007ffff85aa2d0
[48907.307751] RDX: 058852e9b74afa6d RSI: 0000000000000000 RDI: 00007ffff85aa350
[48907.308819] RBP: 00007ffff85cdac0 R08: 00007ffff85aa350 R09: 0000000000000000
[48907.309859] R10: 000078e97902ba88 R11: 000078e9792bb300 R12: 000078e9792123ec
[48907.310725] R13: 000078e9792bb860 R14: 0000002900000007 R15: 0000000000000007
[48907.311533] FS:  000078e979028740 GS:  0000000000000000
[48907.312346] Core dump to |/nix/store/giapq6960djxg53ywyziwpkbhj4ilmx9-systemd/lib/systemd/systemd-coredump pipe failed
```
### Expected behavior
Run successfully

### Additional context
I'm not sure if this is a bug or something related
My System is WSL2 and change some deps
 ``` nix
hardware.nvidia-container-toolkit.enable = true;
hardware.nvidia.package = (
    pkgs.runCommand "nvidia-package" { } ''
      mkdir -p $out/lib
      mkdir -p $out/bin
      mkdir -p $out/share
      # # we cannot just symlink the lib directory because it breaks merging with other drivers that provide the same directory
      ln -s /usr/lib/wsl/lib/libcudadebugger.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libcuda.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libcuda.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libcuda.so.1.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libd3d12core.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libd3d12.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libdxcore.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvcuvid.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvcuvid.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvdxdlkernels.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvidia-encode.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvidia-encode.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvidia-ml.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvidia-opticalflow.so "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvidia-opticalflow.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvoptix.so.1 "$out/lib"
      ln -s /usr/lib/wsl/lib/libnvwgf2umx.so "$out/lib"
      ln -s /usr/lib/wsl/lib/nvidia-smi "$out/lib"

      cp -rn ${config.boot.kernelPackages.nvidiaPackages.stable.bin}/* $out/
      cp -rn ${config.boot.kernelPackages.nvidiaPackages.stable.out}/* $out/

      rm $out/bin/nvidia-smi
      ln -s /usr/lib/wsl/lib/nvidia-smi "$out/bin"

    ''
  );
```
/run/cdi/nvidia-container-toolkit.json
``` json
{
  "cdiVersion": "0.3.0",
  "kind": "nvidia.com/gpu",
  "devices": [
    {
      "name": "all",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/dxg"
          }
        ]
      }
    }
  ],
  "containerEdits": {
    "hooks": [
      {
        "hookName": "createContainer",
        "path": "/nix/store/nqp4im42a376ryaryxrzqy535dxryrbq-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
        "args": [
          "nvidia-ctk",
          "hook",
          "create-symlinks",
          "--link",
          "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/nvidia-smi::/usr/bin/nvidia-smi"
        ]
      },
      {
        "hookName": "createContainer",
        "path": "/nix/store/nqp4im42a376ryaryxrzqy535dxryrbq-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
        "args": [
          "nvidia-ctk",
          "hook",
          "update-ldcache",
          "--ldconfig-path",
          "/nix/store/mg27y4zq8j0m8dn83azqmq02xvfmsd9i-glibc-2.39-52-bin/bin/ldconfig",
          "--folder",
          "/usr/lib/wsl/lib",
          "--folder",
          "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791"
        ]
      }
    ],
    "mounts": [
      {
        "hostPath": "/usr/lib/wsl/lib/libdxcore.so",
        "containerPath": "/usr/lib/wsl/lib/libdxcore.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libcuda.so.1.1",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libcuda.so.1.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libcuda_loader.so",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libcuda_loader.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvdxgdmal.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvdxgdmal.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ml.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ml.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ml_loader.so",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ml_loader.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ptxjitcompiler.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/libnvidia-ptxjitcompiler.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/nvcubins.bin",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/nvcubins.bin",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/nvidia-smi",
        "containerPath": "/usr/lib/wsl/drivers/nvlti.inf_amd64_70bff6400ff3c791/nvidia-smi",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/run/opengl-driver",
        "hostPath": "/run/opengl-driver",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/etc",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/etc",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/share",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/share",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib",
        "hostPath": "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib64",
        "hostPath": "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib64",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/bin/nvidia-cuda-mps-control",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/bin/nvidia-cuda-mps-control",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/bin/nvidia-cuda-mps-server",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/bin/nvidia-cuda-mps-server",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/bin/nvidia-debugdump",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/bin/nvidia-debugdump",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/bin/nvidia-powerd",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/bin/nvidia-powerd",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/bin/nvidia-smi",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/bin/nvidia-smi",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/local/nvidia/lib",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/lib",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "containerPath": "/usr/local/nvidia/lib64",
        "hostPath": "/nix/store/ck0jrygc2cc0vbqjklji0fayyb1d4j6p-nvidia-package/lib",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      }
    ]
  }
}
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36.3-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.3`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338511
