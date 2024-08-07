From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maturin: adopt; refactor; modernize
Date: Wed, 07 Aug 2024 08:08:36 +0000
Message-ID: <319173.c2272875997@nixpkgs.nixlore.dev>
In-Reply-To: <319173@nixpkgs.nixlore.dev>
References: <319173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319173#issuecomment-2272875997
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisec t says 7dd53c5e66979d1ca16333c8f987c5b3c19e094b `maturin: migrate to by-name` broke the `python3Packages.setuptools-rust.tests` eval as:

```
$ nix build --no-link -f. python3Packages.setuptools-rust.tests
error:
       … while evaluating the attribute 'pyo3'
         at pkgs/development/python-modules/setuptools-rust/default.nix:41:3:
           40|
           41|   passthru.tests.pyo3 = callPackage ./pyo3-test { };
             |   ^
           42|

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path 'pkgs/development/tools/rust/maturin/pyo3-test/generic.nix' does not exist
```
