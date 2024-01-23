From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inetutils: set priority lower than util-linux
Date: Tue, 23 Jan 2024 07:33:30 +0000
Message-ID: <281985.c1905449331@nixpkgs.nixlore.dev>
In-Reply-To: <281985@nixpkgs.nixlore.dev>
References: <281985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281985#issuecomment-1905449331
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `ofborg-eval-lib-tests` is [failing](https://gist.github.com/GrahamcOfBorg/bc5d07772fef68f2b4ad44bf6d26d723) for unrelated reasons:
```console
       … while evaluating the attribute 'args' of the derivation 'bootstrap-stage0-glibc-bootstrapFiles'

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/stdenv/generic/make-derivation.nix:352:7:

          351|     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          352|       name =
             |       ^
          353|         let

       error: opening lock file '/nix/var/nix/temproots/2782631': No space left on device
```
I will try to ping ofborg again later.
