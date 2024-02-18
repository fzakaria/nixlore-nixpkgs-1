From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc(nixos): Missing doc for availability of `_module.args.name` in submodules
Date: Sun, 18 Feb 2024 13:00:15 +0000
Message-ID: <289749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289749
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Hello!

While working on a NixOS module, I had a hard time finding how to have an option in `attrsOf (submodule ...)` reference its own name in the attrset as a default value.

I checked in:
- types ref: https://nixos.org/manual/nixos/unstable/#sec-option-types-submodule
- submodule examples: https://nixos.org/manual/nixos/unstable/#section-option-types-submodule

And finally went into the sources where I ended up finding:
https://github.com/NixOS/nixpkgs/blob/6ecec40792e26697eb5c015e04084cea3ebe70cc/lib/types.nix#L764
and where it is set:
https://github.com/NixOS/nixpkgs/blob/6ecec40792e26697eb5c015e04084cea3ebe70cc/lib/types.nix#L781

## Proposal

1. Mention the `name` module parameter available in submodule's module(s)
2. Add an example next to the other submodule examples

FWIW, the REPL code I used to verify it works
```nix
ty = lib.types;
mod = {
  options.foo = lib.mkOption {
    type = ty.attrsOf (ty.submodule ({name, ...}: {
      # Use the option name as it's default value
      options.thename = lib.mkOption { type = ty.str; default = name; };
      # Other option so we have something to set
      options.somevalue = lib.mkOption { type = ty.bool; };
    }));
  };
  config.foo.HELLO.somevalue = true;
}

(lib.evalModules { modules = [ mod ]; }).config.foo.HELLO
# => { somevalue = true; thename = "HELLO"; }
```
## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289749
