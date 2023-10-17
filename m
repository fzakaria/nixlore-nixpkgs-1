From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd.network.netdev: add support for WLAN devices
Date: Tue, 17 Oct 2023 17:32:21 +0000
Message-ID: <261505.rc1362519081@nixpkgs.nixlore.dev>
In-Reply-To: <261505.rc1361815553@nixpkgs.nixlore.dev>
References: <261505@nixpkgs.nixlore.dev> <261505.rc1361815553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261505#discussion_r1362519081
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -468,6 +469,19 @@ let
> [...]
>  
> +      sectionWLAN = checkUnitConfig "WLAN" [
> +        (assertOnlyFields [
> +          "PhysicalDevice"
> +          "Type"
> +          "WDS"
> +        ])
> +        # systemd supports strings here too ("phy0") but index is good enough

I removed the type check and added a comment.
