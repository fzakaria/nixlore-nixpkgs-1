From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 10:58:55 +0000
Message-ID: <398815.rc2044258287@nixpkgs.nixlore.dev>
In-Reply-To: <398815@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044258287
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -57,8 +59,22 @@ rustPlatform.buildRustPackage rec {
>          DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
>        '';
>      };
> -
>      updateScript = nix-update-script { };
> +
> +    withPlugins =

If we include this in the dprint CLI definition, there's a risk of schema mismatches even within the same channel, which could lead to confusion. #370188​

Unlike scenarios involving Node versions and npm packages, or Ruby versions and gems, GNOME and GNOME extensions, this situation differs. Therefore, I recommend removing it from the dprint package definition for now.
