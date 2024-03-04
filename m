From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Mon, 04 Mar 2024 13:49:06 +0000
Message-ID: <284135.rc1511189597@nixpkgs.nixlore.dev>
In-Reply-To: <284135.patch.b5e2cd7a6e77@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.patch.b5e2cd7a6e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1511189597
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -102,6 +102,10 @@ let
>        "systemd-rfkill.service"
>        "systemd-rfkill.socket"
>  
> +      # Boot counting
> +      "boot-complete.target"
> +    ] ++ lib.optional config.boot.loader.systemd-boot.bootCounting.enable "systemd-bless-boot.service" ++ [

Don't we also need `systemd-boot-check-no-failures.service` when `bootCounting.enable = true` ?  Or at least have an option to enable it?
