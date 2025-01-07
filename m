From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Tue, 07 Jan 2025 15:00:33 +0000
Message-ID: <361759.rc1905585844@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1905460038@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1905460038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1905585844
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --conf-file ${configFile} --vardir /var/lib/glpi-agent --daemon --no-fork";
> +        User = "root";
> +        Group = "root";
> +        Restart = "on-failure";
> +        StateDirectory = "glpi-agent";
> +        RuntimeDirectory = "glpi-agent";

Yes RuntimeDirectory is not more needed now that have been removed.
