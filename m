From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mediatomb: remove `with lib;`
Date: Wed, 28 Aug 2024 21:03:11 +0000
Message-ID: <338025.rc1735287795@nixpkgs.nixlore.dev>
In-Reply-To: <338025.patch.1fa5e5eb2cfe@nixpkgs.nixlore.dev>
References: <338025@nixpkgs.nixlore.dev> <338025.patch.1fa5e5eb2cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338025#discussion_r1735287795
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -109,11 +106,11 @@ let
> [...]
>        <autoscan use-inotify="auto">
> -      ${concatMapStrings toMediaDirectory cfg.mediaDirectories}
> +      ${lib.concatMapStrings toMediaDirectory cfg.mediaDirectories}
>        </autoscan>
>        <scripting script-charset="UTF-8">
>          <common-script>${pkg}/share/${name}/js/common.js</common-script>
> -        <playlist-script>${pkg}/share/${name}/js/playlists.js</playlist-script>
> +        <playlist-script>${pkg}/share/${name}/js/playlib.lists.js</playlist-script>

revert
