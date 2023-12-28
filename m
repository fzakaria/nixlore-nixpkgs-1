From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildComposerProject` makes derivations with infinite recursion, hangs interpreter
Date: Thu, 28 Dec 2023 09:22:53 +0000
Message-ID: <277285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277285
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`buildComposerProject` seems to be incompatible with `pkgsStatic` packages. Any attempt to evaluate such packages seems to hang.

### Steps To Reproduce

I tried a few:

- `pkgsStatic.composer-require-checker`
- `pkgsStatic.librenms`

```
$ nix build github:NixOS/nixpkgs#pkgsStatic.composer-require-checker
evaluating derivation 'github:NixOS/nixpkgs#pkgsStatic.composer-require-checker'error: stack overflow (possible infinite recursion)

$ nix build github:NixOS/nixpkgs#pkgsStatic.librenms
evaluating derivation 'github:NixOS/nixpkgs#pkgsStatic.librenms'error: stack overflow (possible infinite recursion)
```

### Expected behavior

Ideally a package should evaluate into a derivation or fail the evaluation quicker.

### Notify maintainers

@drupol 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05.20231228.420b97b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277285
