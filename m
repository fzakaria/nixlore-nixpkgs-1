From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/plantuml-server: fix
Date: Wed, 15 Nov 2023 14:16:07 +0000
Message-ID: <267560.c1812613231@nixpkgs.nixlore.dev>
In-Reply-To: <267560@nixpkgs.nixlore.dev>
References: <267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267560#issuecomment-1812613231
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since 11.x.nix and 12.x.nix are largely identical, I think it's worth factoring out the common code:
> 
> ```
> # 11.x.nix
> { lib, stdenv, fetchurl }:
> 
> import ./common.nix { 
>     inherit lib stdenv fetchurl; 
>     version = "11.0.18";
>     src = ...;
> }
> ```
> 
> ```
> # common.nix
> 
> { lib, stdenv, fetchurl, version, src }:
> 
> stdenv.mkDerivation rec {
>     inherit version src;
>     ...
> }
> ```

Hello @emmanuelrosa, thanks for the review!
Indeed, I factored the common code in the 11.x.nix and 12.x.nix files into a common.nix file.
