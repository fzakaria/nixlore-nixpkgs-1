From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Wed, 31 Jan 2024 21:25:03 +0000
Message-ID: <280322.rc1473482991@nixpkgs.nixlore.dev>
In-Reply-To: <280322.patch.0e65eca7c6c7@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.patch.0e65eca7c6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1473482991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/test/default.nix b/pkgs/pkgs-lib/formats/hocon/test/default.nix
> @@ -0,0 +1,5 @@
> +{ pkgs, ... }:
> +{
> +  comprehensive = pkgs.callPackage ./comprehensive { };
> +  backwards-compatibility = pkgs.callPackage ./backwards-compatibility { };

Here's a perhaps cleaner alternative to `_disableDeprecationWarnings`:

```suggestion
  backwards-compatibility =
    let
      pkgsNoWarn = pkgs.extend (final: prev: {
        lib = prev.lib.extend (libFinal: libPrev: {
          trivial = libPrev.trivial // {
            warn = msg: v: v;
          };
        });
      });
    in pkgsNoWarn.callPackage ./backwards-compatibility { };
```
