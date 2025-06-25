From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Wed, 25 Jun 2025 05:25:04 +0000
Message-ID: <419474.rc2165808302@nixpkgs.nixlore.dev>
In-Reply-To: <419474.rc2165075316@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.rc2165075316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2165808302
X-GitHub-Login: spikespaz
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

That comment you linked covers a very specific circumstance. That is not this circumstance. In this case, that's the reason to use `self.pname` recursively, where it is not a footgun.
