From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: extremely lightweight fixes to support FreeBSD build
Date: Wed, 05 Mar 2025 10:17:42 +0000
Message-ID: <387230.rc1981106009@nixpkgs.nixlore.dev>
In-Reply-To: <387230.patch.9052f5223a59@nixpkgs.nixlore.dev>
References: <387230@nixpkgs.nixlore.dev> <387230.patch.9052f5223a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387230#discussion_r1981106009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quirc/package.nix b/pkgs/by-name/qu/quirc/package.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Small QR code decoding library";
>      license = lib.licenses.isc;
>      maintainers = [ lib.maintainers.raskin ];
> -    platforms = lib.platforms.linux ++ [
> +    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ [

Especially this can be reduced to just unix
