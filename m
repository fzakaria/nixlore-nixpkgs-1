From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Fri, 20 Sep 2024 09:29:21 +0000
Message-ID: <343031.rc1768287970@nixpkgs.nixlore.dev>
In-Reply-To: <343031.rc1767576572@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.rc1767576572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1768287970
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

Found it: https://nix.dev/manual/nix/latest/glossary#package-attribute-set

Update:

```suggestion
    This function creates a derivation, and returns it in the form of a [package attribute set](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) that refers to the derivation's outputs.
    
    `mkDerivation` takes many argument attributes, most of which affect the derivation environment, but [`meta`](#chap-meta) and [`passthru`](#var-stdenv-passthru) only directly affect package attributes.
    
    The `mkDerivation` argument attributes can be made to refer to one another by passing a function to `mkDerivation`. See [Fixed-point argument of `mkDerivation`](#mkderivation-recursive-attributes).
```



> I now just made a first approach that we can use to iterate on and move it into the glossary once it exists.

I wouldn't mind opening a PR after; just figured this would be easier. (And it is if you think this suggestion is good now)

I'll stop making suggestions after this one :crossed_fingers:
