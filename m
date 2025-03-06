From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: koreader: segfault when opening OPDS catalog
Date: Thu, 06 Mar 2025 00:32:38 +0000
Message-ID: <387453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387453
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Cannot open OPDS catalog in KOReader because it will crash with segmentation fault. Cannot reproduce on Debian.

### Steps to reproduce

Instead KOReader from package `koreader`. Launch it, navigate to top bar -> lookup (magnifying glass icon) -> OPDS catalog.

### Expected behaviour

Opens a menu.

### Screenshots

_No response_

### Relevant log output
```console
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 03/05/25-16:27:43
has monolibtic? no (libs/libkoreader-monolibtic.so: cannot open shared object file: No such file or directory)
lib_search_path: libs/?
lib_basic_format: lib%s.so
lib_version_format: lib%s.so.%s
 [*] Version: v2024.11

ffi.load: rt.so.1 (RTLD_GLOBAL)
ffi.findlib: utf8proc [3]
ffi.load: libs/libutf8proc.so.3
ffi.findlib: blitbuffer
ffi.load: libs/libblitbuffer.so
ffi.findlib: SDL2-2.0 [0]
ffi.findlib: SDL2-2.0
ffi.findlib: SDL2
ffi.load: libSDL2-2.0.so.0
Starting SDL in /nix/store/r8rswanhg6va8qn75mwpyzf76vmjljgk-luajit-2.1.1713773202/bin/
ffi.findlib: lodepng
ffi.load: libs/liblodepng.so
03/05/25-16:27:43 INFO  initializing for device Linux 
03/05/25-16:27:43 INFO  framebuffer resolution: {
  h = 800,
  w = 600
} --[[table: 0x7f4902abda98]] 
ffi.findlib: wrap-mupdf
ffi.load: libs/libwrap-mupdf.so
ffi.findlib: sqlite3 [0]
ffi.load: libs/libsqlite3.so.0
ffi.findlib: freetype [6]
ffi.load: libs/libfreetype.so.6
ffi.findlib: harfbuzz [0]
ffi.load: libs/libharfbuzz.so.0
ffi.findlib: zstd [1]
ffi.load: libs/libzstd.so.1
03/05/25-16:27:43 INFO  Loading plugins from directory: plugins 
03/05/25-16:27:43 WARN  Error when loading plugins/newsdownloader.koplugin/main.lua error loading module 'ssl.core' from file 'common/ssl.so':
	libcrypto.so.1.1: cannot open shared object file: No such file or directory 
03/05/25-16:27:43 WARN  Error when loading plugins/exporter.koplugin/main.lua plugins/exporter.koplugin/target/flomo.lua:8: loop or previous error loading module 'socketutil' 
03/05/25-16:27:43 WARN  Error when loading plugins/wallabag.koplugin/main.lua plugins/wallabag.koplugin/main.lua:30: loop or previous error loading module 'socketutil' 
03/05/25-16:27:43 INFO  Loading plugins from directory: /home/ulysses/.config/koreader/plugins/ 
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/run/current-system/sw/bin/zsh
/nix/store/r8rswanhg6va8qn75mwpyzf76vmjljgk-luajit-2.1.1713773202/bin/luajit: plugins/opds.koplugin/opdspse.lua:9: loop or previous error loading module 'socketutil'
stack traceback:
	[C]: in function 'require'
	plugins/opds.koplugin/opdspse.lua:9: in main chunk
	[C]: in function 'require'
	plugins/opds.koplugin/opdsbrowser.lua:12: in main chunk
	[C]: in function 'require'
	plugins/opds.koplugin/opdscatalog.lua:5: in main chunk
	[C]: in function 'require'
	plugins/opds.koplugin/main.lua:23: in function 'showCatalog'
	plugins/opds.koplugin/main.lua:46: in function 'callback'
	frontend/ui/widget/touchmenu.lua:922: in function 'onMenuSelect'
	frontend/ui/widget/touchmenu.lua:216: in function 'handleEvent'
	...
	frontend/ui/widget/container/widgetcontainer.lua:101: in function 'handleEvent'
	frontend/ui/widget/container/widgetcontainer.lua:83: in function 'propagateEvent'
	frontend/ui/widget/container/widgetcontainer.lua:101: in function 'handleEvent'
	frontend/ui/uimanager.lua:911: in function 'sendEvent'
	frontend/ui/uimanager.lua:53: in function '__default__'
	frontend/ui/uimanager.lua:1438: in function 'handleInputEvent'
	frontend/ui/uimanager.lua:1538: in function 'handleInput'
	frontend/ui/uimanager.lua:1582: in function 'run'
	./reader.lua:280: in main chunk
	[C]: at 0x00406340
/nix/store/xcx7pn9k8lcay3spy33rn0pfvpq7lc22-koreader-2024.11/bin/.koreader-wrapped: line 25: 3350919 Segmentation fault      (core dumped) ./reader.lua "${ARGS}"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715057.5ef6c4259808`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@contrun @neonfuz @liberodark

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387453
