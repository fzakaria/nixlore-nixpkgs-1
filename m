From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Mon, 09 Sep 2024 02:44:27 +0000
Message-ID: <340539.rc1749485564@nixpkgs.nixlore.dev>
In-Reply-To: <340539.rc1749476728@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.rc1749476728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1749485564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -37,15 +37,21 @@ let
>    else
>      ./python2/mk-python-derivation.nix;
>  
> -  buildPythonPackage = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
> +  makeFinalAttrsCompatible = fun: attrs:

(Personally I’d rather we move away from custom builder functions to hooks and avoid the need to reimplement all the functionality in every one. But that’s a bigger change.)
