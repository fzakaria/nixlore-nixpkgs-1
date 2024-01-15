From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtracker: 1.0.3 -> 1.0.4, use fetchzip
Date: Mon, 15 Jan 2024 13:33:07 +0000
Message-ID: <280061.rc1452382980@nixpkgs.nixlore.dev>
In-Reply-To: <280061.rc1452370445@nixpkgs.nixlore.dev>
References: <280061@nixpkgs.nixlore.dev> <280061.rc1452370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280061#discussion_r1452382980
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundtracker/default.nix b/pkgs/applications/audio/soundtracker/default.nix
> @@ -8,19 +8,21 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "soundtracker";
> -  version = "1.0.3";
> +  version = "1.0.4";
>  
> -  src = fetchurl {
> +  src = fetchzip {

It makes debugging easier: I can just build soundtracker.src and inspect the source without unpacking it somewhere else first.

It also avoids problems with unstable generated tarballs and often results in better compression (our cache is compressed with zstd iirc). Not the case with this package.

As far as I know there are no disadvantages.
