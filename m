From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Fri, 12 Apr 2024 07:24:53 +0000
Message-ID: <303417.rc1562139975@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561426554@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561426554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1562139975
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/linux.nix b/pkgs/by-name/bi/bitwarden-desktop/linux.nix
> @@ -0,0 +1,159 @@
> [...]
> +, python3, runCommand, rustc, rustPlatform, ... }:
> +
> +let
> +  icon = "bitwarden";
> +  electron = electron_28;
> +in buildNpmPackage rec {
> +  inherit pname meta;
> +  version = "2024.3.0";

> Is there precedent for having the version vary by platform?

I based this work off of how Spotify is [currently packaged](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/audio/spotify). They set the versions independently.

> I think this is the big question here since the two are vastly different derivations: should this just be a separate bitwarden-desktop-bin?

Also here we can look at the Spotify package. There's only one package, where the Darwin version repackages the .dmg and the Linux one is built (very differently) from the Ubuntu Snap package. These OS-specific files have different maintainers. I would prefer to follow that format: have a single `bitwarden-desktop` package (because it is discoverable and means users with e.g. a home-manager configuration for both Darwin and Linux don't need to special-case) but with different maintainers.
