From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 23:13:56 +0000
Message-ID: <382636.rc1957438935@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957437158@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957437158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957438935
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

A related topic is that the pex_build build system is unsuited to nix, due to its fetching of dependencies during build time.
A nix-compatible solution would be to create a package for the pex_build package so we can plug it into the `build-system` field. This package would then be responsible for fetching the EXEs, instead of the packages it is meant to be building
