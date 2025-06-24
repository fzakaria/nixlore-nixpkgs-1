From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Tue, 24 Jun 2025 22:51:16 +0000
Message-ID: <419474.rc2165075316@nixpkgs.nixlore.dev>
In-Reply-To: <419474.patch.29b86572318e@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.patch.29b86572318e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2165075316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -125,24 +125,23 @@ buildNpmPackage {
> [...]
>    desktopItems = [
>      (makeDesktopItem {
> -      exec = "tidal-hifi";
> -      name = "TIDAL Hi-Fi";
> -      desktopName = "tidal-hifi";
> -      genericName = "TIDAL Hi-Fi";
> -      comment = "The web version of listen.tidal.com running in electron with hifi support thanks to widevine.";
> +      name = self.pname;

If I'm not mistaken, it is discouraged to re-use `pname` in the derivation. Please, keep the hard-coded name here.
