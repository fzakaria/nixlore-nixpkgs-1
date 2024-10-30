From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plain string is valid submodule definition
Date: Wed, 30 Oct 2024 01:23:01 +0000
Message-ID: <352243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A string containing a path is a valid definition for a submodule. This is rather surprising, because the definition contains no hint that it will be loaded as a module.
This can lead to a [nasty surprise](https://github.com/NixOS/nix/issues/11764).

### Steps To Reproduce
```nix
nix-repl> with lib; (evalModules { modules = [ { options.foo = mkOption { type = types.submodule {}; }; config.foo = "/home/user/src/nixpkgs/nixos/modules/misc/nixpkgs.nix"; } ]; }).config.foo.nixpkgs.overlays
[ ]
```
### Expected behavior

A type error. `{ imports = [ "/path/to/file.nix" ]; }` is still a valid definition that imports `"/path/to/file.nix"`.

Should path values be allowed? These might be more likely to be modules by virtue of being part of the sources, but this is not guaranteed.

### Screenshots

### Additional context

- Found in https://github.com/NixOS/nix/issues/11764#issuecomment-2445613948

### Notify maintainers

@infinisil @roberth

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352243
