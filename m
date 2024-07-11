From: "matteo4375" <matteo4375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Thu, 11 Jul 2024 21:26:19 +0000
Message-ID: <326374.rc1674712261@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc1674693082@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc1674693082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1674712261
X-GitHub-Login: matteo4375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -41,16 +49,51 @@ let
> [...]
>    };
>  
> -  envLibPath = lib.makeLibraryPath [
> +  minecraft-launcher = stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchzip {
> +      url = "https://launcher.mojang.com/download/Minecraft.tar.gz";

ok done
