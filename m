From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 22:43:37 +0000
Message-ID: <303417.rc1561827992@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561426554@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561426554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561827992
X-GitHub-Login: amarshall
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

Is there precedent for having the version vary by platform? At the very least, it would make [packages search](https://search.nixos.org/packages) be confusing when they differ.

I think this is the big question here since the two are vastly different derivations: should this just be a separate bitwarden-desktop-bin? Honestly not sure, and it would be nice to have some precedent for one way or the other. But the more I reviewed, the more I leaned towards this should just be a separate bitwarden-desktop-bin to reduce confusion, and especially as nearly nothing is shared between the two drvs except some of the meta fields.
