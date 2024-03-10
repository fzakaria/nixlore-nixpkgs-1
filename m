From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sun, 10 Mar 2024 12:43:31 +0000
Message-ID: <284135.rc1518841598@nixpkgs.nixlore.dev>
In-Reply-To: <284135.rc1511189597@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.rc1511189597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1518841598
X-GitHub-Login: JulienMalka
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

> Note that due the simple nature of this check this service is probably not suitable for deployment in most scenarios. It is primarily useful only as example for developing more fine-grained checks to order before boot-complete.target.

This tells me we should maybe only add it as an option, yes.
