From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 17 Jan 2024 12:36:52 +0000
Message-ID: <264593.rc1455454566@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1455454566
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    systemd.services.ntp-rs-metrics = lib.mkIf cfg.metrics.enable {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "";
> +        Group = "";
> +        DynamicUser = true;
> +        ExecStart = [ "" "${lib.makeBinPath [ cfg.package ]}/bin/ntp-metrics-exporter --config=${configFile}" ];

There is one /bin too many here. 
I've just tested and if you enable the metrics, you get the following failure.
an 17 12:11:09 bee (exporter)[1797004]: ntp-rs-metrics.service: Failed at step EXEC spawning /nix/store/pnwp177rbmj6nxzv4bpl9jdy5aa72d5i-ntpd-rs-1.1.0/bin/bin/ntp-metrics-exporter: No such file or directory
