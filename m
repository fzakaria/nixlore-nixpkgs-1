From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: add aarch64-darwin support
Date: Sat, 30 Aug 2025 20:02:08 +0000
Message-ID: <424179.rc2312085112@nixpkgs.nixlore.dev>
In-Reply-To: <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
References: <424179@nixpkgs.nixlore.dev> <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424179#discussion_r2312085112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
> @@ -55,16 +55,15 @@ buildPythonPackage rec {
> [...]
>  
>    nativeCheckInputs = [
>      pytestCheckHook
>      writableTmpDirAsHomeHook
>    ];
>  
> -  NIX_CFLAGS_COMPILE = toString [
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [

This will make `NIX_CFLAGS_COMPILE` not a string on Linux. Otherwise LGTM.
