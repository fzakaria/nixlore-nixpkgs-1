From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Thu, 02 Nov 2023 02:26:36 +0000
Message-ID: <264729.rc1379517581@nixpkgs.nixlore.dev>
In-Reply-To: <264729.rc1378539749@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.rc1378539749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1379517581
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi
> +, pytestCheckHook
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {

the callPackage is not required. see the other python applications in `pkgs/by-name`. I think you'll have to add `python3Packages` to the arguments and then add it as a prefix for `python3Packages.buildPythonApplication`, `python3Packages.pyyaml`, setuptools and pytestHook. or just add `with python3Packages;` between the argument set and buildPythonApplication. I'm not sure which is better.
