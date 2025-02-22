From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sat, 22 Feb 2025 05:40:29 +0000
Message-ID: <384150.rc1966447477@nixpkgs.nixlore.dev>
In-Reply-To: <384150.patch.c60228ad1c0c@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.patch.c60228ad1c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966447477
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -95,6 +98,7 @@ stdenv.mkDerivation rec {
>    makeFlags = optionals (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];
>  
>    cmakeFlags = [
> +    "-G Ninja"

IIRC Cmake hook prefers Ninja generator if it's present in `PATH`, so just adding it to `nativeBuildInputs` should be enough. Is there some specific reason you specify it manually here?
