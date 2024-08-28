From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:25:31 +0000
Message-ID: <335631.rc1735308555@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.8f72002794e3@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.8f72002794e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735308555
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -34,12 +33,12 @@ let
> [...]
>  
> -  kuboFlags = utils.escapeSystemdExecArgs (
> -    optional cfg.autoMount "--mount" ++
> -    optional cfg.enableGC "--enable-gc" ++
> -    optional (cfg.serviceFdlimit != null) "--manage-fdlimit=false" ++
> -    optional (cfg.defaultMode == "offline") "--offline" ++
> -    optional (cfg.defaultMode == "norouting") "--routing=none" ++
> +  kuboFlags = utils.lib.escapeSystemdExecArgs (

revert
