From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Mon, 09 Sep 2024 02:41:07 +0000
Message-ID: <340539.rc1749483745@nixpkgs.nixlore.dev>
In-Reply-To: <340539.rc1749476728@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.rc1749476728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1749483745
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

See:

* https://github.com/NixOS/nixpkgs/pull/234651
* https://github.com/NixOS/nixpkgs/pull/271387
