From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 28 Jul 2024 15:46:20 +0000
Message-ID: <320432.c2254561896@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2254561896
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 6a163e2a36a27e0e52b098b43342bd8531c9ccd9 `rustc: fix building with llvm (#320432)` broke the eval of `pkgsLLVM.betterbird-unwrapped` on` staging` as:

```
$ nix-instantiate -A pkgsLLVM.betterbird-unwrapped
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'override' missing
       at pkgs/applications/networking/browsers/firefox/common.nix:167:18:
          166|   # Force the use of lld and other llvm tools for LTO
          167|   llvmPackages = llvmPackages0.override {
             |                  ^
          168|     bootBintoolsNoLibc = null;
```
