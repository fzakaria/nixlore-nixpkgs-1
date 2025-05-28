From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 15:36:29 +0000
Message-ID: <411760.rc2112210681@nixpkgs.nixlore.dev>
In-Reply-To: <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev> <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#discussion_r2112210681
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -136,24 +136,7 @@ let
>      in
>      finalPackage;
>  
> -  #makeDerivationExtensibleConst = attrs: makeDerivationExtensible (_: attrs);
> -  # but pre-evaluated for a slight improvement in performance.
> -  makeDerivationExtensibleConst =

Not a breaking change because it doesn't escape the `let` clause in which it's defined.

Appreciate the mea culpa in the commit, @roberth ❤️
