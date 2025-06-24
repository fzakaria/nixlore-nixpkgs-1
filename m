From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Tue, 24 Jun 2025 22:51:45 +0000
Message-ID: <419474.rc2165075754@nixpkgs.nixlore.dev>
In-Reply-To: <419474.patch.29b86572318e@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.patch.29b86572318e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2165075754
X-GitHub-Login: GaetanLepage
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

Here I'm less sure... Maybe it's better to switch to `meta.mainProgram` indeed... Not sure though.
