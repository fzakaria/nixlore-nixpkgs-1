From: "Mr-Andersen" <Mr-Andersen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KOReader segmentation fault
Date: Sun, 02 Jun 2024 07:54:54 +0000
Message-ID: <316621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316621
X-GitHub-Login: Mr-Andersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KOReader fails with segmentation fault on every startup.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:NixOS/nixpkgs/805a384895c696f802a9bf5bf4720f37385df547#koreader`

### Expected behavior
KOReader starts up.

### Logs
```
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 06/02/24-11:50:33
 [*] Version: v2024.03.1

ffi.load: libs/libutf8proc.so.3
ffi.load: blitbuffer
ffi.load (assisted searchpath): ./libs/libblitbuffer.so
ffi.load: SDL2
ffi.load: SDL2
Starting SDL in /nix/store/1fgwcl6nws60jic6pq1whiacl3sa28v5-luajit-2.1.1693350652/bin/
ffi.load: libs/liblodepng.so
06/02/24-11:50:33 INFO  initializing for device Linux
06/02/24-11:50:33 INFO  framebuffer resolution: {
  h = 800,
  w = 600
} --[[table: 0x7f81db4b0160]]
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
ffi.load: sqlite3
ffi.load (assisted searchpath): ./libs/libsqlite3.so
06/02/24-11:50:33 INFO  Performing one-time migration for 20191129
06/02/24-11:50:33 INFO  Performing one-time migration for 20200421
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
ffi.load: libs/libzstd.so.1
06/02/24-11:50:33 INFO  /home/aka_dude/.config/koreader/cache/fontlist/fontinfo.dat fopen: No such file or directory -> initializing it
/nix/store/b0819s02jmirc82lzwwd5isdxl23r0rs-koreader-2024.03.1/bin/.koreader-wrapped: line 25: 14871 Segmentation fault      (core dumped) ./reader.lua "${ARGS}"
```
### Notify maintainers

@contrun @neonfuz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
aka_dude@this-system ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - channels(aka_dude): `""`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316621
