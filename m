From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:53:28 +0000
Message-ID: <335603.rc1735532729@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.07d3ecf363d5@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.07d3ecf363d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735532729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -107,14 +104,14 @@ in {
>      # For most files this consists of reading
>      # ${deliantra}/etc/deliantra-server/${name} and appending the user setting
>      # to it.
> -    environment.etc = lib.attrsets.mapAttrs'
> -      (name: value: lib.attrsets.nameValuePair "deliantra-server/${name}" {
> +    environment.etc = lib.attrsets.lib.mapAttrs'
> +      (name: value: lib.attrsets.lib.nameValuePair "deliantra-server/${name}" {

revert
