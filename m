From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:15:38 +0000
Message-ID: <264593.rc1378937124@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378283686@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378283686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378937124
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

> Merging options hidden behind cfg.enable and cfg.enable && cfg.useNetworkingTimeServers is just the same as putting the whole block behind cfg.enable and the second part behind cfg.useNetworkingTimeServers

This wasn't true with `types.attrs` because no deep merging and evaluation of `lib.mkIf` takes place through the module system.
