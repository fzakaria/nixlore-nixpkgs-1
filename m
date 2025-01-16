From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Thu, 16 Jan 2025 07:26:58 +0000
Message-ID: <361373.rc1917872709@nixpkgs.nixlore.dev>
In-Reply-To: <361373.rc1917814422@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev> <361373.rc1917814422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#discussion_r1917872709
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
> @@ -20,21 +39,33 @@ in {
> [...]
>        serviceConfig = {
>          Type = "oneshot";
>        };
>      };
> +
> +    systemd.timers.tzupdate = {
> +      enable = cfg.timer.enable;
> +      interval = cfg.timer.interval;

Fixed, thanks!
