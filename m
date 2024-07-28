From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] faiss: upkeep
Date: Sun, 28 Jul 2024 16:38:06 +0000
Message-ID: <330555.c2254575573@nixpkgs.nixlore.dev>
In-Reply-To: <330555@nixpkgs.nixlore.dev>
References: <330555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330555#issuecomment-2254575573
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 63f6dbf24762f34252109cab6638996bf6475455 `python3Packages.faiss: split into its own derivation` broke `faiss.demos.tests` as:

```
$ nix build --no-link -f. faiss.demos.tests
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

       error: attribute 'pythonSupport' missing
       at pkgs/development/libraries/science/math/faiss/tests.nix:8:8:
            7|
            8| assert faiss.pythonSupport;
             |        ^
            9|
```
