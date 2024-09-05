From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mpd: remove `with lib;`
Date: Thu, 05 Sep 2024 17:46:59 +0000
Message-ID: <339100.rc1745941282@nixpkgs.nixlore.dev>
In-Reply-To: <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
References: <339100@nixpkgs.nixlore.dev> <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339100#discussion_r1745941282
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -83,20 +80,20 @@ in {
> [...]
> -        defaultText = literalExpression ''"''${dataDir}/playlists"'';
> +      playlistDirectory = lib.mkOption {
> +        type = lib.types.path;
> +        default = "${cfg.dataDir}/playlib.lists";
> +        defaultText = lib.literalExpression ''"''${dataDir}/playlib.lists"'';
>          description = ''
> -          The directory where MPD stores playlists. If left as the default value
> +          The directory where MPD stores playlib.lists. If left as the default value

revert
