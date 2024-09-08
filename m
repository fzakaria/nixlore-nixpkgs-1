From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbconflux: fix broken build by replacing versioned code
Date: Sun, 08 Sep 2024 23:51:21 +0000
Message-ID: <340615.rc1749401523@nixpkgs.nixlore.dev>
In-Reply-To: <340615.patch.67fa20c20201@nixpkgs.nixlore.dev>
References: <340615@nixpkgs.nixlore.dev> <340615.patch.67fa20c20201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340615#discussion_r1749401523
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
> @@ -2,26 +2,31 @@
> [...]
> +  setuptools,
> +  versioneer,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nbconflux";
>    version = "0.7.0";
>    format = "setuptools";

Since we’re using `build-system` definitions now, this should be the modern `pyproject = true;` (as opposed to `format = "setuptools";`) to use the new Python build system, and `propagatedBuildInputs` should be renamed to `dependencies`.
