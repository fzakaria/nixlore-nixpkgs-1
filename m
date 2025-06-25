From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Wed, 25 Jun 2025 01:00:07 +0000
Message-ID: <419474.rc2165225498@nixpkgs.nixlore.dev>
In-Reply-To: <419474.rc2165075754@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.rc2165075754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2165225498
X-GitHub-Login: spikespaz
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

Maybe the advice you recall is that using attributes via `rec` is bad, given the wide scope that is a package definition? Certainly, if someone overrides this package and changes the `meta.mainProgram` because the package's executable has been renamed, they'd appreciate the recursion.

Same goes for `pname` in fact, if this definition is used as the base for a fork, and `pname` is changed via `overrideAttrs`, you'd want the desktop entry's filename to not conflict with the upstream one. Doing the same thing with a `let` binding only accomplishes the second purpose, the single source of truth. For overrides, that benefit would be lost.
