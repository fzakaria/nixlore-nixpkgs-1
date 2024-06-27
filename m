From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 14:42:31 +0000
Message-ID: <320189.rc1657269183@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656586890@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656586890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1657269183
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:
> +
> +let
> +  reprint = buildPythonApplication rec {

There's no conflicting feedback here. Nobbz said

> prefer pkgs/by-name
> unless this is really a python package, then use pythonPackages

The phrasing to use `pythonPackages` was incorrect, it should've been `python3Packages`. Other than that, we are in agreement; if it's used for its modules, as I said earlier, then it stays in python-modules. If it's simply a binary, then it goes in pkgs/by-name.

So you need dmt-core in pkgs/by-name using buildPythonApplication, while reprint and verilogae go in python-modules using buildPythonPackage, if I understood the purpose of these packages correctly.
