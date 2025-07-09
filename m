From: "RegularTetragon" <RegularTetragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot: GDExtensions behave poorly
Date: Wed, 09 Jul 2025 23:15:07 +0000
Message-ID: <423915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423915
X-GitHub-Login: RegularTetragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In Godot some addons use .so files linked from your project's addon directory. For example libgodotsteam, which my game uses, results in the following error when opening the project:

```
ERROR: Can't open dynamic library: /home/username/devel/game/addons/godotsteam/linux64/libgodotsteam.linux.template_debug.x86_64.so. Error: libstdc++.so.6: cannot open shared object file: No such file or directory.
   at: open_dynamic_library (drivers/unix/os_unix.cpp:896)
ERROR: Can't open GDExtension dynamic library: 'res://addons/godotsteam/godotsteam.gdextension'.
```
This leads to further errors within the Godot project whenever classes from these libraries are used.


As far as I can tell there isn't a properly support way to handle this on NixOS. Steam-run used to work for me but it no longer does after an update.

### Steps to reproduce

Create an empty godot project

Create an addons folder

Install a GDExtension based addon such as godotsteam

Run `godot --editor .` in the directory of your project

Errors occur.

### Expected behaviour

The godot package should successfully load .so files from the addons directory, or there should be a system like python.withPackages but for .gdextensions.

### Screenshots

_No response_

### Relevant log output

```console
$ steam-run godot .
: Can't open dynamic library: /home/vael/devel/bub-machine-gun/addons/godotsteam/linux64/libgodotsteam.linux.template_debug.x86_64.so. Error: libstdc++.so.6: cannot open shared object file: No such file or directory.
   at: open_dynamic_library (drivers/unix/os_unix.cpp:896)
ERROR: Can't open GDExtension dynamic library: 'res://addons/godotsteam/godotsteam.gdextension'.
   at: open_library (core/extension/gdextension.cpp:702)
ERROR: Error loading extension: 'res://addons/godotsteam/godotsteam.gdextension'.
   at: load_extensions (core/extension/gdextension_manager.cpp:291)
ERROR: Can't open dynamic library: /home/vael/devel/bub-machine-gun/addons/steam-multiplayer-peer/bin/linux/libsteam-multiplayer-peer.linux.template_debug.x86_64.so. Error: libsteam_api.so: cannot open shared object file: No such file or directory.
   at: open_dynamic_library (drivers/unix/os_unix.cpp:896)
ERROR: Can't open GDExtension dynamic library: 'res://addons/steam-multiplayer-peer/steam-multiplayer-peer.gdextension'.
   at: open_library (core/extension/gdextension.cpp:702)
ERROR: Error loading extension: 'res://addons/steam-multiplayer-peer/steam-multiplayer-peer.gdextension'.
   at: load_extensions (core/extension/gdextension_manager.cpp:291)


$ file /home/vael/devel/bub-machine-gun/addons/godotsteam/linux64/

.linux.template_debug.x86_64.so
/home/vael/devel/bub-machine-gun/addons/godotsteam/linux64/libgodotsteam.linux.template_debug.x86_64.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@shiryel  @corngood 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/423915
