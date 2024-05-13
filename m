From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bochs: refactor
Date: Mon, 13 May 2024 00:47:06 +0000
Message-ID: <307276.rc1597760905@nixpkgs.nixlore.dev>
In-Reply-To: <307276.rc1582027009@nixpkgs.nixlore.dev>
References: <307276@nixpkgs.nixlore.dev> <307276.rc1582027009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307276#discussion_r1597760905
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
> @@ -143,8 +143,10 @@ stdenv.mkDerivation (finalAttrs: {
>        Intel x86 CPU, common I/O devices, and a custom BIOS.
>      '';
>      license = lib.licenses.lgpl2Plus;
> +    mainProgram = "bochs";
>      maintainers = with lib.maintainers; [ AndersonTorres ];
>      platforms = lib.platforms.unix;
> +    broken = stdenv.isDarwin;

OK, then I will break it on Darwin, and wait for the Darwin dudes.
