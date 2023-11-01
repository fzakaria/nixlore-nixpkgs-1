From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:35:57 +0000
Message-ID: <264593.rc1378283686@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378283686
X-GitHub-Login: h7x4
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

Merging options hidden behind `cfg.enable` and `cfg.enable && cfg.useNetworkingTimeServers` is just the same as putting the whole block behind `cfg.enable` and the second part behind `cfg.useNetworkingTimeServers`

I've also done a few other things, since it was easier to just edit them in this diff anyway:

- Replaced `services.timesyncd.enable = lib.mkForce false;` with an assertions, explaining why it's bad. Silently overriding options like this is not a good idea IMO.
- Made the `systemd-timedated` environment variable `mkDefault`, as there is no reason for us to force this.
- Removed an empty string in `ExecStart` and just made it a single string.
- Same with the metrics exporter
- The flip is a bit redundant. I think I see what you're going for with it being easier to read the thing you're applying the map to first, but this function is small enough that it just causes more confusion in this case.

```suggestion
  config = lib.mkIf cfg.enable {
    assertions = [
		  {
			  assertion = !config.services.timesyncd.enable;
				message = ''
				  `ntpd-rs` is not compatible with `services.timesyncd`. Please disable one of them.
				'';
			}
		];

    environment.systemPackages = [ pkgs.ntpd-rs ];
    systemd.packages = [ pkgs.ntpd-rs ];

    systemd.services.systemd-timedated.environment = {
		  SYSTEMD_TIMEDATED_NTP_SERVICES = lib.mkDefault "ntpd-rs.service";
		};

    systemd.services.ntpd-rs = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        User = "";
        Group = "";
        DynamicUser = true;
        ExecStart = "${pkgs.ntpd-rs}/bin/ntp-daemon --config=${configFile}";
      };
    };

    systemd.services.ntp-rs-metrics = lib.mkIf cfg.metrics.enable {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        User = "";
        Group = "";
        DynamicUser = true;
        ExecStart = "${pkgs.ntpd-rs}/bin/ntp-metrics-exporter --config=${configFile}";
      };
    };
    
    services.ntpd-rs.config.source = lib.mkIf cfg.useNetworkingTimeServers (map (ts: {
      mode = "server";
      address = ts;
    }) config.networking.timeServers);
	};
```
