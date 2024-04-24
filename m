From: "trm109" <trm109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ags (unstable): systemtray service not working (missing packages)
Date: Wed, 24 Apr 2024 03:08:00 +0000
Message-ID: <306446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306446
X-GitHub-Login: trm109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ags` (only available on unstable as of 4/23/2024) reports DbusmenuGtk3 missing, making it impossible to use systemtray widgets.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `ags` into your `environment.systemPackages` from the unstable channel.
2. `$` `echo 'const systemtray = await Service.import("systemtray")' > config.js`
3. `$` `ags`
```console
(com.github.Aylur.ags:1280775): Gjs-WARNING **: 22:49:04.336: JS ERROR: Error: Requiring DbusmenuGtk3, version none: Typelib file for namespace 'DbusmenuGtk3' (any version) not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://DbusmenuGtk3/:3:25
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:266:34
```
### Expected behavior
ags should report no JS errors, and finish execution (since there is nothing besides an import in step 2).

### Screenshots
N/A

### Additional context
The official flake version runs fine: `nix run github:Aylur/ags`
### Notify maintainers
@foo-dogsquared

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240410.b2cf36f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306446
