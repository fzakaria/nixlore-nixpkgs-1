From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: update to 4.7.0, drop all the old versions
Date: Tue, 02 Jul 2024 00:06:54 +0000
Message-ID: <323822.rc1661651792@nixpkgs.nixlore.dev>
In-Reply-To: <323822.r2152426034@nixpkgs.nixlore.dev>
References: <323822@nixpkgs.nixlore.dev> <323822.r2152426034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323822#discussion_r1661651792
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
> @@ -1,28 +1,27 @@
>  { lib, fetchFromGitHub, python3 }:
> -
> -let
> +python3.pkgs.buildPythonApplication rec {

1. are we finalAttrs yet?
2. python3.pkgs should be changed to python3Packages - or someone will come from the depths of some gehenna to complain about splicing, cross compiling and packages breaking on MIPS32.
