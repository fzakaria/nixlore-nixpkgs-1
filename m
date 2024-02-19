From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.4 -> 1.1.10
Date: Mon, 19 Feb 2024 11:51:25 +0000
Message-ID: <289256.rc1494433318@nixpkgs.nixlore.dev>
In-Reply-To: <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
References: <289256@nixpkgs.nixlore.dev> <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289256#discussion_r1494433318
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -1,20 +1,22 @@
> -{ buildPythonPackage, fetchPypi, libmysqlclient, lib, pythonOlder }:
> +{ buildPythonPackage, fetchPypi, libmysqlclient, wheel, setuptools, packaging, lib, pythonOlder }:
>  
>  buildPythonPackage rec {
>    pname = "mariadb";
> -  version = "1.1.4";
> +  version = "1.1.10";
>    format = "setuptools";

Could you please replace this line with `pyproject = true;` to avoid the legacy build?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
