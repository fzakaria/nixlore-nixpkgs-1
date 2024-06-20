From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: init at 3.3.0
Date: Thu, 20 Jun 2024 16:44:52 +0000
Message-ID: <320946.rc1647862464@nixpkgs.nixlore.dev>
In-Reply-To: <320946.rc1646651870@nixpkgs.nixlore.dev>
References: <320946@nixpkgs.nixlore.dev> <320946.rc1646651870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320946#discussion_r1647862464
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "mathutils";
> +  version = "3.3.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {

In this case, this project doesn't have tests, and the maintainer doesn't tag which commits they released. That's why I decided to fetch from pypi.

But after thinking about this, I think it's better to fetch from gitlab indeed, also because it makes easier to audit the code. After all, I have no guarantee the pypi package is shipping the code in the repository... So changing that, yes!
