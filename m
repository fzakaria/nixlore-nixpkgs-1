From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: Crash on launch
Date: Sat, 08 Mar 2025 21:35:16 +0000
Message-ID: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blender segmentation faults while trying to start up:

```sh_session
$ blender
Writing: /tmp/blender.crash.txt
[1]    37601 segmentation fault (core dumped)  blender
```

The file `/tmp/blender.crash.txt` contained this:
```
# Blender 4.2.3, Unknown revision

# backtrace
/run/current-system/sw/bin/blender() [0xdf3b63]
/run/current-system/sw/bin/blender() [0x68bc30]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(+0x40620) [0x6686f9cb3620]
/run/current-system/sw/bin/blender() [0xe8953c]
/run/current-system/sw/bin/blender() [0xe8959d]
/run/current-system/sw/bin/blender() [0xe45494]
/run/current-system/sw/bin/blender() [0xe5fd15]
/run/current-system/sw/bin/blender() [0xe64a6f]
/run/current-system/sw/bin/blender() [0x63b660]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(+0x2a27e) [0x6686f9c9d27e]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x89) [0x6686f9c9d339]
/run/current-system/sw/bin/blender() [0x686fb5]

# Python backtrace
```

System information:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.73-hardened1, NixOS, 24.11 (Vicuna), 24.11.715344.48913d8f9127`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels([my username]): `""`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainers: @amarshall @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388300
