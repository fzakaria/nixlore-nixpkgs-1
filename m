From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add efiBootOptionDescription option
Date: Sun, 07 Jul 2024 20:40:06 +0000
Message-ID: <325347.rc1667760542@nixpkgs.nixlore.dev>
In-Reply-To: <325347.patch.b37217e3a7ad@nixpkgs.nixlore.dev>
References: <325347@nixpkgs.nixlore.dev> <325347.patch.b37217e3a7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325347#discussion_r1667760542
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -38,7 +38,9 @@ let
>  
>      configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
>  
> -    inherit (cfg) consoleMode graceful editor;
> +    inherit (cfg) consoleMode graceful editor efiBootOptionDescription;
> +
> +    setEfiBootOptionDescription = cfg.efiBootOptionDescription != null;

Why not do this test on the python side?
