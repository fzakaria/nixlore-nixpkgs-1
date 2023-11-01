From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 16:09:18 +0000
Message-ID: <264593.rc1379006362@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378283686@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378283686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1379006362
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,60 @@
> [...]
> +    })
> +    (lib.mkIf (cfg.enable && cfg.useNetworkingTimeServers) {
> +      services.ntpd-rs.config.source = lib.flip builtins.map config.networking.timeServers (ts: {
> +        mode = "server";
> +        address = ts;
> +      });
> +    })
> +  ];

> Made the systemd-timedated environment variable mkDefault, as there is no reason for us to force this.

I've kept it at the default priority since there should be only one NTP server active at a time. This kind of guards against that and also indicates that the user better know what's going on before `mkForce` this to another unit.
