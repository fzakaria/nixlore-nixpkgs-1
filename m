From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:10:06 +0000
Message-ID: <264593.rc1378930351@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378283686@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378283686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378930351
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

> Replaced services.timesyncd.enable = lib.mkForce false; with an assertions, explaining why it's bad. Silently overriding options like this is not a good idea IMO.
> Made the systemd-timedated environment variable mkDefault, as there is no reason for us to force this.

This is the same as the `services.chrony` module does it so I just copied the behavior. I will take another look what makes more sense.

> Removed an empty string in ExecStart and just made it a single string.

This is done to override `ExecStart` from the upstream provided service unit.
