From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixVersions.nix_2_26: cross-compiled nix fails to evaluate
Date: Fri, 14 Feb 2025 04:28:17 +0000
Message-ID: <381952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381952
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Cross-compiled nix fails to evaluate

### Steps to reproduce

```console
sh-5.2$ nix eval github:nixos/nixpkgs/451b0d33a79cfa63b5c4ca76b5dfe6d9d546d7a6#nixVersions.nix_2_26
«derivation /nix/store/138iqr1slvczk3y790ppxvizw8412yfq-nix-2.26.1.drv»
sh-5.2$ nix eval github:nixos/nixpkgs/451b0d33a79cfa63b5c4ca76b5dfe6d9d546d7a6#pkgsCross.aarch64-multiplatform.nixVersions.nix_2_26
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/5ci04l7ljffh6pimh2pxwqz83q8845gh-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/5ci04l7ljffh6pimh2pxwqz83q8845gh-source/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute should be found
```

### Expected behaviour

Eval succeeds

### System metadata

```console
sh-5.2$ nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://github.com/nixos/nixpkgs/archive/nixos-unstable.tar.gz' into the Git cache...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250214.2699d76`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`
```

### Notify maintainers


@roberth 

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381952
