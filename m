From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix cross compilation
Date: Fri, 23 Feb 2024 06:56:27 +0000
Message-ID: <290761.c1960818473@nixpkgs.nixlore.dev>
In-Reply-To: <290761@nixpkgs.nixlore.dev>
References: <290761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290761#issuecomment-1960818473
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops sorry it _looked_ reasonably close to the original passing of buildroot things…
> 
> But now this version breaks some native overrides?

oh, the [ofborg output](https://gist.github.com/GrahamcOfBorg/ba162fb3f6eee06b487dda25692eb42c)?

```
       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/development/python-modules/tensorflow/default.nix:241:8:

          240|       # Necessary to fix the "`GLIBCXX_3.4.30' not found" error
          241|       (icu.override { inherit stdenv; })
             |        ^
          242|       jsoncpp

       … while calling anonymous lambda
```
       
weird, i would think that should work. maybe i need to use `makeOverridable` instead of `callPackage`. i'll poke around later/tomorrow.
