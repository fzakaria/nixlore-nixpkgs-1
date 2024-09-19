From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Thu, 19 Sep 2024 20:52:17 +0000
Message-ID: <343031.rc1767576572@nixpkgs.nixlore.dev>
In-Reply-To: <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1767576572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -42,6 +42,17 @@ let
>    inherit (import ../../build-support/lib/cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
>    inherit (import ../../build-support/lib/meson.nix { inherit lib stdenv; }) makeMesonFlags;
>  
> +  /**
> +    This function returns a derivation.

Returning a derivation is not entirely accurate, because a derivation is a "store level" concept whereas the return value of `mkDerivation` also has attributes that are not part of the derivation.
In my view, the attribute `type = "derivation";` is merely a historical artifact that we keep around for compatibility, and we should take advantage of the distinction between derivations as a low level mechanism for building things, and package attribute sets as the domain-specific objects that we care about when doing package management in Nix and the Nix language. For more context, see https://github.com/NixOS/nix/issues/6507.

We can give a general description of `mkDerivation` that hasn't been given anywhere yet, as all of the Nixpkgs manual awkwardly describes aspects of the function, but never the function itself.

```suggestion
    This function creates a derivation, and returns it in the form of a package attribute set that refers to the derivation's outputs.
    
    `mkDerivation` takes many argument attributes, most of which affect the derivation environment, but [`meta`](#chap-meta) and [`passthru`](#var-stdenv-passthru) only directly affect package attributes.
    
    The `mkDerivation` argument attributes can be made to refer to one another by passing a function to `mkDerivation`. See [Fixed-point argument of `mkDerivation`](#mkderivation-recursive-attributes).
```
