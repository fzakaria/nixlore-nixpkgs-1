From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 09:36:00 +0000
Message-ID: <331157.rc1698214473@nixpkgs.nixlore.dev>
In-Reply-To: <331157.patch.994f07afddb8@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.patch.994f07afddb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698214473
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3,
> +  python3Packages,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

now that it's in python-modules, you need to use `buildPythonPackage` otherwise importing from python will not work.

also you can/should use buildPythonPackage from callPackage arguments
