From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:52:33 +0000
Message-ID: <335603.rc1735532129@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.eb3a044360ed@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.eb3a044360ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735532129
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -116,22 +113,22 @@ in {
>      # For most files this consists of reading ${crossfire}/etc/crossfire/${name}
>      # and appending the user setting to it; the motd, news, and rules are handled
>      # specially, with user-provided values completely replacing the original.
> -    environment.etc = lib.attrsets.mapAttrs'
> -      (name: value: lib.attrsets.nameValuePair "crossfire/${name}" {
> +    environment.etc = lib.attrsets.lib.mapAttrs'
> +      (name: value: lib.attrsets.lib.nameValuePair "crossfire/${name}" {

revert
