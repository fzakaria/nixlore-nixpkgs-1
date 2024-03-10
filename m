From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Sun, 10 Mar 2024 12:17:56 +0000
Message-ID: <271762.rc1518835794@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc1472150464@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc1472150464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r1518835794
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -32,20 +32,56 @@ let
> [...]
>      ./mk-python-derivation.nix
>    else
>      ./python2/mk-python-derivation.nix;
>  
> -  buildPythonPackage = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
> +  # This ensures that the function argument of buildPython* is always mirrored
> +  # and that buildPython*.override is always preserved.
> +  decorateBuildPyhon = f: lib.pipe f (map preserveFunctionOverride [

Ahh! You're right. Thanks!
