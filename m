From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:46:06 +0000
Message-ID: <271023.rc1409953279@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1409925000@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1409925000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409953279
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

> A possible solution might be to name the package `pywalfox-native` maybe? But we can leave it at `pywalfox` as well I guess.

worth noting that nixpkgs packags kinda have two different places where packages are given name.

one os `pname`, package name attribute in derivation, this is what tools like nix-env show when you install pacakges

second name is name of attribute in nixpkgs that reefers to the package, eg nix-env -iA nixpkgs.packagename

I propose to change both to `pywalfox-native`
