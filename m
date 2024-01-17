From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: fix metrics service
Date: Wed, 17 Jan 2024 14:19:05 +0000
Message-ID: <281555.rc1455686738@nixpkgs.nixlore.dev>
In-Reply-To: <281555.rc1455682671@nixpkgs.nixlore.dev>
References: <281555@nixpkgs.nixlore.dev> <281555.rc1455682671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281555#discussion_r1455686738
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -74,13 +74,13 @@ in
> [...]
> +    systemd.services.ntpd-rs-metrics = lib.mkIf cfg.metrics.enable {
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
>          User = "";
>          Group = "";
>          DynamicUser = true;
> -        ExecStart = [ "" "${lib.makeBinPath [ cfg.package ]}/bin/ntp-metrics-exporter --config=${configFile}" ];
> +        ExecStart = [ "" "${lib.makeBinPath [ cfg.package ]}/ntp-metrics-exporter --config=${configFile}" ];

This won't work since there is no `meta.mainProgram`.
