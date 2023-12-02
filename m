From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Sat, 02 Dec 2023 15:59:34 +0000
Message-ID: <271481.rc1412831754@nixpkgs.nixlore.dev>
In-Reply-To: <271481.patch.2b0bf78df61b@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.patch.2b0bf78df61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1412831754
X-GitHub-Login: SuperSandro2000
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

```suggestion
        ExecStart = "${lib.getExe cfg.package} -f -Lo -c ${cfg.configFile} ${cfg.listenAddress}:${toString cfg.port}";
```
nit
