From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sun, 25 Aug 2024 17:55:52 +0000
Message-ID: <337289.rc1730403663@nixpkgs.nixlore.dev>
In-Reply-To: <337289.rc1730397474@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev> <337289.rc1730397474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#discussion_r1730403663
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -18,6 +18,7 @@ let
>    busIDType = lib.types.strMatching "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?";
>    ibtSupport = cfg.open || (nvidia_x11.ibtSupport or false);
>    settingsFormat = pkgs.formats.keyValue { };
> +  isOpen = cfg.open == true;

By marking the type `type = lib.types.bool;` and not providing `default`, user still has to choose.
