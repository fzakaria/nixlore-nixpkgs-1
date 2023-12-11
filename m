From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS PyQGIS bug/crash regression
Date: Mon, 11 Dec 2023 14:53:52 +0000
Message-ID: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I ran into a bug in QGIS which I described in an [upstream bug report](https://github.com/qgis/QGIS/issues/55505). To summarise, constructing some objects in the embedded Python is not possible as usual, and trying to work around the bug results in a crash.

Importantly, this only happens in the current (unstable or 23.11) NixOS build of QGIS, not in the upstream Flatpak or in a 22.05 NixOS build.

### Steps To Reproduce

1. Run recent NixOS QGIS build with `nix run github:NixOS/nixpkgs/nixos-23.11#qgis`.
1. Open Python Console (`Ctrl-Alt-P`) and run `QgsRuleBasedRenderer.Rule(QgsSymbol.defaultSymbol(QgsWkbTypes.LineGeometry))`
   You should get this error: `Rule(): not enough arguments`
1. Run `QgsRuleBasedRenderer.Rule(QgsSymbol.defaultSymbol(QgsWkbTypes.LineGeometry), None, label="")`
   QGIS should crash with SIGSEGV.
1. Run the same on an older package (`nix run github:NixOS/nixpkgs/nixos-22.05#qgis`) or from the Flatpak. The first example should work without errors and the second should throw an error (invalid args).

### Expected behavior
Same as the official Flatpak: no crashes and a success for the first code snippet.

### Notify maintainers

@imincik @lsix

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 24.05 (Uakari), 24.05pre555097.91050ea1e57e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273561
