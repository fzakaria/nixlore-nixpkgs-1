From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sun, 25 Aug 2024 17:54:53 +0000
Message-ID: <337289.rc1730403490@nixpkgs.nixlore.dev>
In-Reply-To: <337289.rc1730397474@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev> <337289.rc1730397474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#discussion_r1730403490
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -18,6 +18,7 @@ let
>    busIDType = lib.types.strMatching "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?";
>    ibtSupport = cfg.open || (nvidia_x11.ibtSupport or false);
>    settingsFormat = pkgs.formats.keyValue { };
> +  isOpen = cfg.open == true;

That just reversed the changes of this PR. The intention was to use `null` to signal the user had to choose.
