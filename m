From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 30 Apr 2025 18:28:06 +0000
Message-ID: <400930.rc2069234718@nixpkgs.nixlore.dev>
In-Reply-To: <400930.rc2065216880@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev> <400930.rc2065216880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#discussion_r2069234718
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -244,21 +317,62 @@ let
> [...]
> +            rm "$EDOPRO_DIR"/config/io.github.edo9300.EDOPro.desktop.in
> +        fi
> +
> +        # Different versions provide different assets. Some are necessary for the game to run properly (configs for
> +        # where to get incremental updates from, online servers, card scripting, certificates for communication etc),
> +        # and some are optional nice-haves (example decks). It's also possible to override assets with custom skins.
> +        #
> +        # Don't try to manage all of this across versions, just inform the user that they may need to migrate their

Simplicity, being able to *eventually* get *a* version of these bumps in, lack of spoons to fully figure this out any time soon.

If you want to figure out which files we need to keep synced, and the best way of syncing these without overwriting user-touched files, feel free to send a patch for me to apply.
