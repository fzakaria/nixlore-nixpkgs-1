From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbconflux: fix broken build by replacing versioned code
Date: Sun, 08 Sep 2024 23:33:37 +0000
Message-ID: <340615.rc1749395583@nixpkgs.nixlore.dev>
In-Reply-To: <340615.patch.67fa20c20201@nixpkgs.nixlore.dev>
References: <340615@nixpkgs.nixlore.dev> <340615.patch.67fa20c20201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340615#discussion_r1749395583
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
> @@ -2,26 +2,33 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nbconflux";
>    version = "0.7.0";
>    format = "setuptools";
> -  disabled = isPy27; # no longer compatible with python 2 urllib
> +  disabled = pythonOlder "3.2"; # SafeConfigParser was deprecated here

This is now unnecessary and can be dropped, because `versioneer` encodes its requirements (well, it would be unnecessary in general because we don’t package a Python 3.2 implementation anyway, though).

LGTM other than that!
