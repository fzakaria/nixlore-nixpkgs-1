From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudlog: fix QSL images, SSTV scans, and awards JSON files
Date: Wed, 16 Apr 2025 16:22:31 +0000
Message-ID: <399257.rc2047292469@nixpkgs.nixlore.dev>
In-Reply-To: <399257.patch.c79c23b4ab3d@nixpkgs.nixlore.dev>
References: <399257@nixpkgs.nixlore.dev> <399257.patch.c79c23b4ab3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399257#discussion_r2047292469
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -63,7 +63,7 @@ let
>        ln -s ${dbFile} $out/application/config/database.php
>  
>        # link writable directories
> -      for directory in updates uploads backup logbook; do
> +      for directory in updates uploads backup logbook assets/qslcard images/eqsl_card_images; do

I've only fixed features I use and could validate, but looking at the [installation docs](https://github.com/magicbug/Cloudlog/wiki/Installation#3-set-directory-ownership-and-permissions) I'm quite sure we also need to add `assets/sstvimages`
