From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourage the use of `lib.extendDerivation` on overridable derivations
Date: Fri, 16 Aug 2024 18:45:27 +0000
Message-ID: <335184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335184
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`lib.extendDerivation` is designed for low-level (`builtins.derivation`-level) operations and is unaware of existing overriding attributes. Applying it to `stdenv.mkDerivation`-generated derivations breaks the overriding functionality (#288148).

Considering that constructing an override-aware `extendDerivation` makes the implementation even more complicated (#269785) and that `stdenv.mkDerivation` already provides `passthru` and `meta.broken` to support the attribute-attaching and conditional-throwing functionality of `extendDerivation`, we should encourage the use of them, leaving `extendDerivation` to the low-level use such as implementing `stdenv.mkDerivation`.

In addition to protecting existing overriding, switching from `lib.extendDerivation` to `passthru` and `meta.broken` also makes the attached attributes and constraints overridable, and it's easier for people to test the packages marked broken than those disabled by `extendDerivation`.

The only drawback of switching from `lib.extendDerivation` to `meta.broken` is that we cannot customize the latter's error message. Still, we could add such functionality to the `stdenv.mkDerivation` if the community desires it. We could discuss the design through an RFC. Before that, we could expose an additional attribute in `passthru` indicating the passing or failing of specific constraints. E.g., we could expose `passthru.pythonUnsupported` when a particular version of the Python interpreter does not support a Python module.

Cc: @infinisil, @roberth, @FRidh

### Steps to reproduce

Please have a look at #288148 for the full reproducer.

```nix
nix-repl> hello-with-ans = lib.extendDerivation true { ans = 42; } pkgs.hello
nix-repl> hello-with-ans.ans
42

nix-repl> (hello-with-ans.overrideAttrs { }).ans
error: attribute 'ans' missing

nix-repl> (hello-with-ans.override { }).ans
error: attribute 'ans' missing
```

```nix
nix-repl> hello-five = lib.extendDerivation (builtins.trace "2 + 2 != 5" false) { } pkgs.hello

nix-repl> hello-five
trace: 2 + 2 != 5
error: assertion 'condition' failed
«derivation

nix-repl> hello-five.overrideAttrs { }
«derivation /nix/store/hyljyc0pml0l1gxqmrxby45q8gwidxgd-hello-2.12.1.drv»

nix-repl> hello-five.override { }
«derivation /nix/store/hyljyc0pml0l1gxqmrxby45q8gwidxgd-hello-2.12.1.drv»
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335184
