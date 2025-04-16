From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 16 Apr 2025 21:49:04 +0000
Message-ID: <361571.rc2047816973@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2030271362@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2030271362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2047816973
X-GitHub-Login: averyvigolo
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

Previously, no, most of these paths are hardcoded to `/etc/pihole` and could not be changed.

With v6 things are a bit better - you can specify the paths for certain database files, but I think the daemon still puts some files in `/etc/pihole`.
`/etc/pihole/pihole.toml` is hardcoded as far as I can tell.
I'll change the default config to move what can be configured out of `/etc/pihole` into `/var/lib/pihole`, which is where database files etc belong really
