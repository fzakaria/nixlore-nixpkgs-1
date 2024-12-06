From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: enableLocalBilling + memory limit for cronjobs
Date: Fri, 06 Dec 2024 10:35:46 +0000
Message-ID: <361153.rc1873014337@nixpkgs.nixlore.dev>
In-Reply-To: <361153.rc1873011084@nixpkgs.nixlore.dev>
References: <361153@nixpkgs.nixlore.dev> <361153.rc1873011084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361153#discussion_r1873014337
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -376,6 +391,9 @@ in
>        # enable fast ping by default
>        "ping_rrd_step" = 60;
>  
> +      # set default memory limit to 1G
> +      "php_memory_limit" = lib.mkDefault 1024;

This is LibreNMS config and LibreNMS expects an integer here. So shorthands will not work.

It is hardcoded to megabytes as you can see here: https://github.com/librenms/librenms/blob/47a9e2b7da2d48f9e55692894a349c0192c9b51a/includes/init.php#L109
