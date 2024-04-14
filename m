From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Sun, 14 Apr 2024 21:49:16 +0000
Message-ID: <303969.rc1564942475@nixpkgs.nixlore.dev>
In-Reply-To: <303969.patch.09864485c507@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.patch.09864485c507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1564942475
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {

This was the only use of `fetchurl`, so if this becomes either `fetchzip` or `fetchFromGitHub` it should be removed from the input arguments.
