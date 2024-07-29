From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: wrap llvmPackages when using LLVM with callPackage
Date: Mon, 29 Jul 2024 05:39:29 +0000
Message-ID: <330754.c2254986476@nixpkgs.nixlore.dev>
In-Reply-To: <330754@nixpkgs.nixlore.dev>
References: <330754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330754#issuecomment-2254986476
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you test the eval? Maybe I'm doing it wrong. It fails for me as:

```
$ nix eval github:NixOS/nixpkgs/pull/330754/head#pkgsLLVM.betterbird-unwrapped
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'stdenv' missing
       at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/pkgs/applications/networking/browsers/firefox/common.nix:177:28:
          176|   # LTO requires LLVM bintools including ld.lld and llvm-ar.
          177|   buildStdenv = overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
             |                            ^
          178|     bintools = if ltoSupport then buildPackages.rustc.llvmPackages.bintools else stdenv.cc.bintools;

$ nix eval github:NixOS/nixpkgs/pull/330754/merge#pkgsLLVM.betterbird-unwrapped
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'stdenv' missing
       at /nix/store/7fzm97kg6m5nh0623wx1b5h45n6g05g0-source/pkgs/applications/networking/browsers/firefox/common.nix:177:28:
          176|   # LTO requires LLVM bintools including ld.lld and llvm-ar.
          177|   buildStdenv = overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
             |                            ^
          178|     bintools = if ltoSupport then buildPackages.rustc.llvmPackages.bintools else stdenv.cc.bintools;
```

Moving formatting changes to a separate commit might get it a bit easier to review what the PR changes WRT evaluation.
