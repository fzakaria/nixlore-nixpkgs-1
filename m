From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/k3s: can't run tests: error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life
Date: Tue, 09 Apr 2024 17:21:14 +0000
Message-ID: <302883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302883
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```sh
❯ nix-build default.nix -A multi-node
error:
       … while evaluating the 'name' attribute of a derivation

         at «none»:0: (source not available)

       … while evaluating the attribute 'value'

         at /home/bbigras/src/nixpkgs/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life
❯ nix-build default.nix -A single-node
error:
       … while evaluating the 'name' attribute of a derivation

         at «none»:0: (source not available)

       … while evaluating the attribute 'value'

         at /home/bbigras/src/nixpkgs/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. cd nixpkgs/nixos/tests/k3s
2. `nix-build default.nix -A single-node` or `nix-build default.nix -A multi-node`

### Expected behavior

success

### Screenshots

### Additional context

### Notify maintainers

@euank @mic92 @superherointj @yajo

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302883
