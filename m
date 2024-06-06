From: "minec-aw" <minec-aw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Spectacle
Date: Thu, 06 Jun 2024 02:26:11 +0000
Message-ID: <317617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317617
X-GitHub-Login: minec-aw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. in configuration.nix:
```
nixpkgs.config.cudaSupport = true;
services.desktopManager.plasma6.enable = true;
```
2. sudo nixos-rebuild switch
### Build log

```
error: builder for '/nix/store/188jmmlavypibznbksn678zsisj7lcdh-spectacle-24.05.0.drv' failed with exit code 1;
       last 10 log lines:
       > 
       > CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FindCUDA.cmake:883 (message):
       >   Specify CUDA_TOOLKIT_ROOT_DIR
       > Call Stack (most recent call first):
       >   /nix/store/w8jrw4jvkl2lgxsj88z7g1vk8376f2fi-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/w8jrw4jvkl2lgxsj88z7g1vk8376f2fi-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:82 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/188jmmlavypibznbksn678zsisj7lcdh-spectacle-24.05.0.drv'.
```

### Additional context

The problem goes away when `nixpkgs.config.cudaSupport = false;`

### Notify maintainers

@K900 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317617
