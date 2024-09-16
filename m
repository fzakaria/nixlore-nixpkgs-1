From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: withCFlags doesn't work for musl stdenv
Date: Mon, 16 Sep 2024 03:36:49 +0000
Message-ID: <342201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342201
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```nix
# python-with-fno-plt.nix
{
  pkgs ?
  import (builtins.fetchTarball {
    name = "nixos-unstable";
    url = https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz;
  }) {
      config = {
        replaceStdenv = { pkgs, ... }: pkgs.pkgsMusl.stdenv;
      };
      overlays = [
        (self: super: {
          stdenv = super.withCFlags ["-fno-plt"] super.stdenv;
        })
      ];
    },
}:
pkgs.python3


```
The above example does not work for musl based builds but **does work** for the normal stdenv.
```
error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
  - NIX_CFLAGS_COMPILE: in `env`: " -fno-plt"; in derivation arguments: " -static-libstdc++"
```
If you remove **replaceStdenv** then it works.

### Notify maintainers

@thoughtpolice
@dtzWill
@alyssais
@yu-re-ka

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342201
