From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Sun, 14 Jan 2024 13:50:01 +0000
Message-ID: <264593.rc1451737462@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1413065902@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1413065902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1451737462
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    systemd.services.ntp-rs-metrics = lib.mkIf cfg.metrics.enable {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "";
> +        Group = "";
> +        DynamicUser = true;
> +        ExecStart = [ "" "${pkgs.ntpd-rs}/bin/ntp-metrics-exporter --config=${configFile}" ];

That overrides the settings from the upstream unit.
