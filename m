From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mame: fix on darwin
Date: Sun, 12 Jan 2025 20:54:29 +0000
Message-ID: <371422.rc1912534922@nixpkgs.nixlore.dev>
In-Reply-To: <371422.patch.66ec56eddb0e@nixpkgs.nixlore.dev>
References: <371422@nixpkgs.nixlore.dev> <371422.patch.66ec56eddb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371422#discussion_r1912534922
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -156,7 +157,10 @@ stdenv.mkDerivation rec {
>    # to the final package after we figure out how they work
>    installPhase =
>      let
> -      icon = "${papirus-icon-theme}/share/icons/Papirus/32x32/apps/mame.svg";
> +      icon = fetchurl {

Why this change?
