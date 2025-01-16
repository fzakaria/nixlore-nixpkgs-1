From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Thu, 16 Jan 2025 09:09:47 +0000
Message-ID: <361759.rc1918086470@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1918086470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    systemd.services.glpi-agent = {
> +      description = "GLPI Agent";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --conf-file ${configFile} --vardir /var/lib/glpi-agent --daemon --no-fork";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --conf-file ${configFile} --vardir ${cfg.stateDir}  --daemon --no-fork";
```
It would be nice to introduce a `stateDir` option for this.
