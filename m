From: "valff" <valff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD CLI is broken
Date: Wed, 08 Nov 2023 10:56:06 +0000
Message-ID: <266246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266246
X-GitHub-Login: valff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/263599, the standard FreeCAD command-line interface as described in https://wiki.freecad.org/Start_up_and_Configuration and also by `FreeCAD --help` is broken. This is what happens when I try to use `--module-path` option:

```
$ FreeCAD --module-path /nix/store/mdvqjz4l2p55j2crq6gz4yz7p7y7h2f4-freecad-render-2023.02.06
unknown option --module-path
usage: /nix/store/5zn1mcv2f7dxzy0carv32v8ddkxnp2yx-freecad-0.21.1/bin/FreeCAD [option] ... [-c cmd | -m mod | file | -] [arg] ...
Try `python -h' for more information.
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6(+0x3da70) [0x7f5dfc255a70]
#1  /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6(+0x15f15d) [0x7f5dfc37715d]
#2  /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/libpython3.11.so.1.0(+0x1183a3) [0x7f5dfe5183a3]
#3  /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/libpython3.11.so.1.0(Py_EncodeLocale+0x5a) [0x7f5dfe535cba]
#4  /nix/store/5zn1mcv2f7dxzy0carv32v8ddkxnp2yx-freecad-0.21.1/bin/FreeCAD() [0x407a1d]
#5  /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6(+0x27fce) [0x7f5dfc23ffce]
#6  /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6(__libc_start_main+0x89) [0x7f5dfc240089]
#7  /nix/store/5zn1mcv2f7dxzy0carv32v8ddkxnp2yx-freecad-0.21.1/bin/FreeCAD() [0x408e05]
```

As a workaround, a working build of freecad 0.21.1 can be fetched from this pinned commit (flake input):
```
    nixpkgs-unstable-freecad.url = "nixpkgs/f99e5f03cc0aa231ab5950a15ed02afec45ed51a";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266246
