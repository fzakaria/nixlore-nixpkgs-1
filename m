From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs: after `require`ing the package in which they are defined, functions are incorrectly flagged as `subr`s as according to `subrp`
Date: Sat, 20 Apr 2024 21:45:51 +0000
Message-ID: <305635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305635
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Like is written in this issue's title: after `require`ing the package in which they are defined, functions are incorrectly flagged as `subr`s as according to `subrp`.

This causes downstream issues like the built-in `apropos-documentation` failing to find documentation for the function.

### Steps To Reproduce

Reproduce with `emacs -Q` (also happens with `emacs -q`), where `pkgs.emacs.version == "29.3"` (which is the case in e.g. nixpkgs revision cfd6b5fc90b15709b780a5a1619695a88505a176), by evaluating:
```elisp
(progn 
	(require 'browse-url)
    (subrp (symbol-function 'browse-url-at-point)))
```

### Expected behavior

It should evaluate to `nil`, but evaluates to `t`.

### Additional context

I tested on the same-versioned flatpak package; there it evaluates to `nil` as expected.

### Notify maintainers

@AndersonTorres 
@adisbladis 
@jwiegley 
@lovek323 
@matthewbauer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-76060800daily20240311-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0n86420hx4bydkpx8q7a4vqw46f5ihhp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305635
