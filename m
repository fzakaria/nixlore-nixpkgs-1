From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 23:11:23 +0000
Message-ID: <382636.rc1957438501@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957437158@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957437158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957438501
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,23 +2,26 @@
>    lib,
>    buildPythonPackage,
>    fetchPypi,
> -  hatchling,
> +  setuptools,

Sort of; dep grabbing is cached after the package has been successfully built by the build infra behind nixpkgs.
So an approach [like the one suggested here](https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957416102) would ultimately yield a built wheel containing the exes.
Users of this package would not have to go through the build process again afaik.
