From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nebula: undefined variable in meta.maintainers
Date: Fri, 16 Aug 2024 10:16:45 +0000
Message-ID: <335077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335077
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```bash
nix repl <<< "(($(curl https://raw.githubusercontent.com/NixOS/nixpkgs/master/nixos/modules/services/networking/nebula.nix)){config={}; lib={};pkgs={};}).meta.maintainers"
```
### Log
[ error: undefined variable 'numinit'

       at «string»:273:24:

          272|
          273|   meta.maintainers = [ numinit ];
             |                        ^

### Additional context

it seems that `with maintainers;` has been forgotten in https://github.com/NixOS/nixpkgs/commit/de5e0cf11be284dde72ff6297fc410a9e74502ab .

### Notify maintainers

@numinit

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335077
