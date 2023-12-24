From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yubioath-flutter
Date: Sun, 24 Dec 2023 06:49:56 +0000
Message-ID: <276412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276412
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *yubioath-flutter*
`nix build nixpkgs#yubioath-flutter`

### Build log
```
❯ nix log '/nix/store/zm76i6m184h5fs9yaihjxinqym3f6vkn-yubioath-flutter-6.2.0-dart-deps-list.json.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/8vm4mcm7j05jpaywqs259vgx781jxzky-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
'/nix/store/yhkl29rlrxvizgzw7382zzpgrvb58f7q-yubioath-flutter-6.2.0-dart-deps/pubspec/pubspec.lock' -> './pubspec.lock'
Resolving dependencies...
! intl 0.18.1 (overridden in ./pubspec_overrides.yaml)
Got dependencies!
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
The Flutter SDK is not available.
```
### Additional context

The flutter derivation has been [drastically updated recently](https://github.com/NixOS/nixpkgs/pull/262789).
I think it may be related.  I see no recent changes in the `yubioath-flutter` module.

### Notify maintainers

@lukegb @hacker1024

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276412
