From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password unable to build
Date: Mon, 23 Sep 2024 16:39:05 +0000
Message-ID: <341801.c2368810983@nixpkgs.nixlore.dev>
In-Reply-To: <341801@nixpkgs.nixlore.dev>
References: <341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341801#issuecomment-2368810983
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mysterious problem indeed. Happy to help if I can but there isn't enough information to reproduce - what's the nixpkgs hash? Ideally please provide a `nix build nixpkgs/<hash>#package` invocation that reproduces the failure.

Here's what I get:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs/12228ff1752d7b7624a54e9c1af4b222b3c1073b#pkgsStatic._1password-gui --dry-run

error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation '1password-static-x86_64-unknown-linux-musl-8.10.36'
         whose name attribute is located at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'installPhase' of derivation '1password-static-x86_64-unknown-linux-musl-8.10.36'
         at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/pkgs/applications/misc/1password-gui/linux.nix:70:3:
           69|
           70|   installPhase =
             |   ^
           71|     let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sharedLibrary' missing
       at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/pkgs/development/libraries/gobject-introspection/default.nix:146:33:
          145|   postCheck = ''
          146|     rm $out/lib/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary}
             |                                 ^
          147|   '';

```
I've passed `pkgsStatic` because I see that your drv has musl in the name, but that's just me trying to guess your machine configuration.
