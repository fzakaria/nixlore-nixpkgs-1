From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy310Packages.cffi: make proper package
Date: Mon, 03 Feb 2025 20:55:02 +0000
Message-ID: <379130.rc1940011346@nixpkgs.nixlore.dev>
In-Reply-To: <379130.patch.e0812fc1f8a7@nixpkgs.nixlore.dev>
References: <379130@nixpkgs.nixlore.dev> <379130.patch.e0812fc1f8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379130#discussion_r1940011346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -12,7 +12,17 @@
>  }:
>  
>  if isPyPy then
> -  null
> +  buildPythonPackage {
> +    pname = "cffi";
> +    version = "1.17.0"; # Not super important. "Update" when convenient.

We should move this in a let in and re-use it accross the dummy project.
