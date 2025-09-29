From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_4.configfile: fix build for aarch64
Date: Mon, 29 Sep 2025 14:36:01 +0000
Message-ID: <375078.rc2388227894@nixpkgs.nixlore.dev>
In-Reply-To: <375078.patch.a7dee2baa999@nixpkgs.nixlore.dev>
References: <375078@nixpkgs.nixlore.dev> <375078.patch.a7dee2baa999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375078#discussion_r2388227894
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1385,7 +1417,7 @@ let
>              MEMORY_HOTPLUG = yes;
>              MEMORY_HOTPLUG_DEFAULT_ONLINE = whenOlder "6.14" yes;
>              MHP_DEFAULT_ONLINE_TYPE_ONLINE_AUTO = whenAtLeast "6.14" yes;
> -            MEMORY_HOTREMOVE = yes;
> +            MEMORY_HOTREMOVE = whenAtLeast "5.7" yes;

`ZONE_DEVICE` relies on this
