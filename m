From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:06:46 +0000
Message-ID: <353131.rc1826575068@nixpkgs.nixlore.dev>
In-Reply-To: <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev> <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#discussion_r1826575068
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -283,11 +268,7 @@ let
> [...]
>          else throw "Dependency is not of a valid type: ${concatMapStrings (ix: "element ${toString ix} of ") ([index] ++ positions)}${name} for ${attrs.name or attrs.pname}")
>        deps;
> -in if builtins.length erroneousHardeningFlags != 0
> -then abort ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
> -  inherit erroneousHardeningFlags hardeningDisable hardeningEnable knownHardeningFlags;
> -})
> -else let
> +in let

This is actually needed to prevent an infinite recursion.
