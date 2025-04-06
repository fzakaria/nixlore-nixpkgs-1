From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 06 Apr 2025 21:05:48 +0000
Message-ID: <361571.rc2030271362@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2030271362
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,144 @@
> [...]
> +      ];
> +    };
> +
> +    environment.etc."pihole/dns-servers.conf" = {
> +      user = ftlCfg.user;
> +      group = ftlCfg.group;
> +      text = cfg.dnsServers;
> +    };

Is this location not configurable in pihole? Generally, I would say it's better to put this in a store location, and point pihole to that.
