From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:56:27 +0000
Message-ID: <335603.rc1735534457@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.6c707fe30f92@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.6c707fe30f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735534457
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/freefall.nix b/nixos/modules/services/hardware/freefall.nix
> @@ -34,8 +31,8 @@ in {
>  
>      mkService = dev:
>        assert dev != "";
> -      let dev' = utils.escapeSystemdPath dev; in
> -      nameValuePair "freefall-${dev'}" {
> +      let dev' = utils.lib.escapeSystemdPath dev; in

revert
