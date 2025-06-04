From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.hasCmakeConfigModules: init
Date: Wed, 04 Jun 2025 14:53:47 +0000
Message-ID: <410516.rc2126814899@nixpkgs.nixlore.dev>
In-Reply-To: <410516.rc2126687371@nixpkgs.nixlore.dev>
References: <410516@nixpkgs.nixlore.dev> <410516.rc2126687371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410516#discussion_r2126814899
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-blosc/1.nix b/pkgs/development/libraries/c-blosc/1.nix
> @@ -54,15 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = with lib; {
>      description = "Blocking, shuffling and loss-less compression library";
>      homepage = "https://www.blosc.org";
>      changelog = "https://github.com/Blosc/c-blosc/releases/tag/v${finalAttrs.version}";
> -    pkgConfigModules = [
> -      "blosc"
> -    ];
> +    pkgConfigModules = [ "blosc2" ];

Thanks for fixing me, I have opened a pr https://github.com/NixOS/nixpkgs/pull/413931 to partially revert this change in c-blosc.
Still, i think we should propagate buildInputs in c-blosc2.
