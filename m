From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixosOptionsDoc` generates config for the built-in module system option `_module.args`.
Date: Tue, 05 Mar 2024 13:59:09 +0000
Message-ID: <293510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293510
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Generating module options documentation with `nixosOptionsDoc` generates config for the built-in module system option `_module.args` since https://github.com/NixOS/nixpkgs/commit/b9756b4de176bbf2086702050d24f8f90fd0f4d9.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create minimal example:
```nix
# generate-doc.nix
with import <nixpkgs> {};
  {}: let
    eval = lib.evalModules {
      specialArgs = {inherit pkgs;};
      modules = [(_: {_module.check = false;})];
    };
    optionsDoc = nixosOptionsDoc {
      inherit (eval) options;
    };
  in
    runCommand "options-doc.md" {} ''
      cat ${optionsDoc.optionsCommonMark} > $out
    ''
```
2. Run `nix-build generate-doc.nix`
3. Observe that result contains a chapter about `_module.args`

### Expected behavior

An empty result, like prior to https://github.com/NixOS/nixpkgs/commit/b9756b4de176bbf2086702050d24f8f90fd0f4d9.

Alternatively documentation at `nixosOptionsDoc` about how to disable generating documentation for built-in options.

### Additional context

I wonder what is the best way of hiding the built-in module system options from docs.

Ways I came up with:

### User filters the eval result
```
  eval = lib.evalModules {
    specialArgs = {inherit pkgs;};
    modules = [ (_: {_module.check = false;}) ];
  };

  cleanEval = lib.filterAttrsRecursive (n: v: n != "_module") eval;
```
### User makes `_module.args` internal
```
# my-module.nix
{ ... }: {
  options._module.args = lib.mkOption {
    internal = true;
  };
  ...
}
```
### Extend nixosOptionsDoc with a filter

See https://github.com/NixOS/nixpkgs/pull/293494

### Notify maintainers

@asymmetric @ryantm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - channels(istobic): `""`
 - nixpkgs: `/home/istobic/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293510
