From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libva segmentation faults on wayland
Date: Thu, 28 Mar 2024 19:49:24 +0000
Message-ID: <299818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299818
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Segfault with recent libva. Affects mpv (with gpu target) but can be reproduced with `vainfo`

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-shell -p libva-utils --run vainfo
Trying display: wayland
libva info: VA-API version 1.20.0
/tmp/nix-shell-51278-0/rc: line 3: 53303 Segmentation fault      (core dumped) vainfo
```
### Screenshots
```console
Mar 28 15:46:29 fw systemd-coredump[53305]: [🡕] Process 53303 (vainfo) of user 1001 dumped core.
                                            
                                            Module libXdmcp.so.6 without build-id.
                                            Module libXau.so.6 without build-id.
                                            Module libffi.so.8 without build-id.
                                            Module libxcb-dri3.so.0 without build-id.
                                            Module libX11-xcb.so.1 without build-id.
                                            Module libXfixes.so.3 without build-id.
                                            Module libXext.so.6 without build-id.
                                            Module libxcb.so.1 without build-id.
                                            Module libva-wayland.so.2 without build-id.
                                            Module libdrm.so.2 without build-id.
                                            Module libva-drm.so.2 without build-id.
                                            Module libva-x11.so.2 without build-id.
                                            Module libX11.so.6 without build-id.
                                            Module libva.so.2 without build-id.
                                            Module vainfo without build-id.
                                            Stack trace of thread 53303:
                                            #0  0x00007f8b47f24c7c VA_DRM_GetDriverNames (libva-wayland.so.2 + 0x2c7c)
                                            #1  0x00007f8b480a9fda vaInitialize (libva.so.2 + 0x3fda)
                                            #2  0x0000000000402488 main (vainfo + 0x2488)
                                            #3  0x00007f8b47d610ce __libc_start_call_main (libc.so.6 + 0x280ce)
                                            #4  0x00007f8b47d61189 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28189)
                                            #5  0x00000000004028f5 _start (vainfo + 0x28f5)
                                            ELF object binary architecture: AMD x86-64
Mar 28 15:46:29 fw systemd[1]: systemd-coredump@5-53304-0.service: Deactivated successfully.
```
### Additional context
```console
Mar 28 15:46:29 fw kernel: vainfo[53303]: segfault at 0 ip 00007f8b47f24c7c sp 00007fffc76b66a0 error 4 in libva-wayland.so.2.2000.0[7f8b47f24000+1000] likely on CPU 8 (core 16, socket 0)
Mar 28 15:46:29 fw kernel: Code: 41 56 41 55 49 89 f5 41 54 49 89 d4 55 53 48 81 ec 98 01 00 00 64 48 8b 04 25 28 00 00 00 48 89 84 24 88 01 00 00 48 8b 47 68 <8b> 38 e8 ed f4 ff ff 48 85 c0 0f 84 04 01 00 00 48 8b 78 10 48 89
```
```
13th Gen Intel(R) Core(TM) i5-1340P
```
(Framework 13" Intel)

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240327.2726f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/y45vqv6pa8bhgag1dw86rvi6rk55xhxn-source
 ````
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299818
