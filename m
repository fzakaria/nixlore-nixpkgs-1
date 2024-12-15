From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Sun, 15 Dec 2024 22:46:06 +0000
Message-ID: <361759.rc1885915585@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1885915585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +    # Service
> +    systemd.services.glpi-agent = {
> +      description = "GLPI Agent";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/glpi-agent --conf-file /etc/glpi-agent/agent.cfg --vardir /var/lib/glpi-agent/var --daemon --no-fork";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --conf-file /etc/glpi-agent/agent.cfg --vardir /var/lib/glpi-agent/var --daemon --no-fork";
```
