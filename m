From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:34:14 +0000
Message-ID: <335631.rc1735315920@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.c666e7b2dd9f@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.c666e7b2dd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735315920
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -1,176 +1,173 @@
> [...]
> +        then lib.boolToString value
>          else toString value;
>  
> -  filterNull = filterAttrs (_: v: v != "" && v != null && v != []);
> +  lib.filterNull = lib.filterAttrs (_: v: v != "" && v != null && v != []);
>  
> -  argsAttrToList = args: mapAttrsToList (name: value: "${name} " + mkArgValue value ) (filterNull args);
> +  argsAttrToList = args: lib.mapAttrsToList (name: value: "${name} " + mkArgValue value ) (lib.filterNull args);

revert `lib.filterNull`
