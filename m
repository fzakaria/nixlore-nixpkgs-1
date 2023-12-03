From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Sun, 03 Dec 2023 11:44:17 +0000
Message-ID: <271481.rc1413055816@nixpkgs.nixlore.dev>
In-Reply-To: <271481.rc1412831754@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.rc1412831754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1413055816
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmpd.nix b/nixos/modules/services/monitoring/snmpd.nix
> @@ -0,0 +1,60 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services."snmpd" = {
> +      description = "Simple Network Management Protocol (SNMP) daemon.";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${cfg.package}/bin/snmpd -f -Lo -c ${cfg.configFile} ${cfg.listenAddress}:${toString cfg.port}";

@SuperSandro2000 , done in [4f7bced](https://github.com/NixOS/nixpkgs/pull/271481/commits/4f7bcedcceb08a37ba87953812ae60bd73b6180b)
