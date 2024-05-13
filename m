From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bochs: refactor
Date: Mon, 13 May 2024 00:17:42 +0000
Message-ID: <307276.rc1597749019@nixpkgs.nixlore.dev>
In-Reply-To: <307276.rc1582027009@nixpkgs.nixlore.dev>
References: <307276@nixpkgs.nixlore.dev> <307276.rc1582027009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307276#discussion_r1597749019
X-GitHub-Login: Qyriad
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

it's certainly still broken on aarch64-darwin for me
[z1xcamxmlhndf8vrzsk2gknrm4whqdvl-bochs-2.8.drv.log](https://github.com/NixOS/nixpkgs/files/15288092/z1xcamxmlhndf8vrzsk2gknrm4whqdvl-bochs-2.8.drv.log)
