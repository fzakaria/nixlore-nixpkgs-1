From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Mon, 16 Sep 2024 16:48:15 +0000
Message-ID: <335631.rc1761496478@nixpkgs.nixlore.dev>
In-Reply-To: <335631.rc1761471317@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.rc1761471317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1761496478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -308,14 +305,14 @@ in
> [...]
>        };
>      };
>  
> -    systemd.services = mapAttrs'
> +    systemd.services = lib.mapAttrs'
>        (name: c:
> -        nameValuePair "syncoid-${escapeUnitName name}" (mkMerge [
> +        lib.nameValuePair "syncoid-${lib.escapeUnitName name}" (lib.mkMerge [

https://github.com/NixOS/nixpkgs/pull/342347
