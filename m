From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:59:49 +0000
Message-ID: <264593.rc1378994498@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378283686@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378283686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378994498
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

Regarding the assertion: We should actually ensure that only one NTP server is running. We have service modules for multiple NTP services. This is not specific to timesyncd but timesyncd is automatically enabled so that's why we need to make sure it is being disabled. The assertion is good, I'll also add it to chrony.
