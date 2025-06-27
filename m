From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Fri, 27 Jun 2025 15:10:36 +0000
Message-ID: <419474.rc2172256230@nixpkgs.nixlore.dev>
In-Reply-To: <419474.rc2165075754@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.rc2165075754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2172256230
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -125,24 +125,23 @@ buildNpmPackage {
> [...]
> -      comment = "The web version of listen.tidal.com running in electron with hifi support thanks to widevine.";
> +      name = self.pname;
> +      desktopName = "TIDAL Hi-Fi";
> +      genericName = "Music Player";
> +      comment = self.meta.description;
>        icon = "tidal-hifi";
> -      startupNotify = true;
> +      exec = self.meta.mainProgram;

Very hypothetical, but LGTM.
