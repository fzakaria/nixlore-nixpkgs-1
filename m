From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildComposerProject` makes derivations with infinite recursion, hangs interpreter
Date: Thu, 04 Sep 2025 08:18:58 +0000
Message-ID: <277285.c3252461317@nixpkgs.nixlore.dev>
In-Reply-To: <277285@nixpkgs.nixlore.dev>
References: <277285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277285#issuecomment-3252461317
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #273586, this is not a buildComposerProject* problem, but a problem with the PHP packaging itself, i.e. `pkgsStatic.phpXX` also fails to evaluate.

The interesting traces are:

```
       … from call site
         at /home/ma27/Projects/nixpkgs/pkgs/stdenv/adapters.nix:37:7:
           36|       _: mkDerivationSuper: args:
           37|       (mkDerivationSuper args).overrideAttrs f
             |       ^
           38|     );

       … while calling 'overrideAttrs'
         at /home/ma27/Projects/nixpkgs/pkgs/development/interpreters/php/generic.nix:384:15:
          383|             overrideAttrs =
          384|               f:
             |               ^
          385|               let

       … while evaluating php
         at /home/ma27/Projects/nixpkgs/pkgs/development/interpreters/php/generic.nix:391:15:
          390|               in
          391|               php;
             |               ^
          392|             inherit ztsSupport;

       … from call site
         at /home/ma27/Projects/nixpkgs/pkgs/development/interpreters/php/generic.nix:389:23:
          388|                 );
          389|                 php = generic (args // { phpAttrsOverrides = newPhpAttrsOverrides; });
             |                       ^
          390|               in

       (18536 duplicate frames omitted)

       … while calling 'mkDerivation'
         at /home/ma27/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:66:18:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           67|
```

so essentially the static adapter calls `overrideAttrs` which in turn causes a deep recursion (18536 duplicate frames omitted) until the override is applied everywhere.

I don't see right now where this comes from (or why I cannot trigger thish with overrides without `pkgsStatic` in a custom `overrideAttrs`). I guess there's no real way around finding the source of this and working around the recursion somehow.
