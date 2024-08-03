From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: do homedir management with systemd.tmpfiles
Date: Sat, 03 Aug 2024 18:38:57 +0000
Message-ID: <332050.rc1702859441@nixpkgs.nixlore.dev>
In-Reply-To: <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
References: <332050@nixpkgs.nixlore.dev> <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332050#discussion_r1702859441
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -327,15 +332,23 @@ in
> [...]
> +      "d ${smokepingHome}/cache 0750 ${cfg.user} ${cfg.user}"
> +      "d ${smokepingHome}/data 0750 ${cfg.user} ${cfg.user}"
> +      # create symlings
> +      "L+ ${smokepingHome}/css - - - - ${cfg.package}/htdocs/css"
> +      "L+ ${smokepingHome}/js - - - - ${cfg.package}/htdocs/js"
> +      "L+ ${smokepingHome}/smokeping.fcgi - - - - ${cgiHome}"
> +      # recursively adjust access mode and ownership (in case config change)
> +      "Z ${smokepingHome} 0750 ${cfg.user} ${cfg.user}"

`0750` is actually tighter security than the `0711` that was there before, because everything under that was `0755`.

The world-access is replaced with `nginx` being added to the smokeping group.
