From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Sun, 13 Oct 2024 22:22:24 +0000
Message-ID: <340722.rc1798603654@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781885@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1798603654
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -507,12 +507,19 @@ in {
> [...]
>  
> -      services.initrd-nixos-activation = {
> -        after = [ "initrd-fs.target" ];
> -        requiredBy = [ "initrd.target" ];
> -        unitConfig.AssertPathExists = "/etc/initrd-release";
> -        serviceConfig.Type = "oneshot";
> -        description = "NixOS Activation";
> +      services.initrd-find-nixos-closure = {

Done.
