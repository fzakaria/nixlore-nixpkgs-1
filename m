From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender seg fault on nixos-24.05
Date: Mon, 12 Aug 2024 14:04:20 +0000
Message-ID: <334143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334143
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat /proc/cpuinfo  | grep "model name" | head -n1
model name      : Intel(R) Core(TM) i5-3427U CPU @ 1.80GHz

$ glxinfo  | grep Graphics
    Device: Mesa Intel(R) HD Graphics 4000 (IVB GT2) (0x166)
OpenGL renderer string: Mesa Intel(R) HD Graphics 4000 (IVB GT2)

$ nix-info 
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.5, channels(root): "nixos-24.05", channels(nawal): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

$ nix-shell -p blender
[nix-shell:~]$ blender
Writing: /tmp/blender.crash.txt
Segmentation fault (core dumped)

[nix-shell:~]$ cat /tmp/blender.crash.txt
# Blender 4.1.1, Unknown revision

# backtrace
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xd8cf43]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0x66c78c]
/nix/store/87848rvrg5c7jmplpi0iapvbxyj9kfid-glibc-2.39-52/lib/libc.so.6(+0x3ff30) [0x7f2809252f30]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xe14dac]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xe14e0d]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xdd9404]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xdf0cb7]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0xdf653f]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0x61dbb0]
/nix/store/87848rvrg5c7jmplpi0iapvbxyj9kfid-glibc-2.39-52/lib/libc.so.6(+0x2a10e) [0x7f280923d10e]
/nix/store/87848rvrg5c7jmplpi0iapvbxyj9kfid-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7f280923d1c9]
/nix/store/67wzn3pw3100q86qazcwkrkwg99zidi2-blender-4.1.1/bin/blender() [0x6683c5]
# Python backtrace




[nix-shell:~]$ env LIBGL_DEBUG=verbose blender
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/nawal/.drirc: No such file or directory.
using driver i915 for 11
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/nawal/.drirc: No such file or directory.
pci id for fd 11: 8086:0166, driver crocus
MESA-LOADER: dlopen(/run/opengl-driver/lib/dri/crocus_dri.so)
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/nawal/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/nawal/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/nawal/.drirc: No such file or directory.
Using DRI3 for screen 0
Writing: /tmp/blender.crash.txt
Segmentation fault (core dumped)





$ nix-shell -p blender -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
[nix-shell:~]$ blender
/build/blender-2.90.0/intern/ghost/intern/GHOST_WindowX11.cpp:206: X11 glXChooseVisual() failed, verify working openGL system!
initial window could not find the GLX extension
Writing: /tmp/blender.crash.txt

[nix-shell:~]$ cat /tmp/blender.crash.txt
# Blender 2.90.0, Unknown revision

# backtrace
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(BLI_system_backtrace+0x33) [0x32301a3]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender() [0xbc025c]
/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6(+0x380f0) [0x7f82fd4940f0]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender() [0xea6278]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(wm_window_ghostwindows_ensure+0x2d) [0xea62ed]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(WM_check+0x5e) [0xe7c6ae]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(wm_homefile_read+0x31d) [0xe8a98d]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(WM_init+0x137) [0xe8ef17]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(main+0x2dd) [0xb6fbed]
/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6(__libc_start_main+0xed) [0x7f82fd47fc7d]
/nix/store/nxyrxj02c7qdr2rph45a5pbqz9rvlxjj-blender-2.90.0/bin/blender(_start+0x2a) [0xbbc8aa]
# Python backtrace
```

This seems related: https://github.com/NixOS/nixpkgs/issues/75868

I have this in configuration.nix:
```nix
    hardware.opengl.extraPackages = [
        pkgs.vaapiIntel
        pkgs.mesa.drivers
    ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334143
