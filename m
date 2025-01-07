From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Tue, 07 Jan 2025 06:32:38 +0000
Message-ID: <361759.rc1904966835@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1904966835
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,66 @@
> [...]
> +        ExecStartPre = [
> +          "+${pkgs.coreutils}/bin/mkdir -p /var/lib/glpi-agent/var"
> +        ];
> +        ExecStart = "${lib.getExe cfg.package} --conf-file ${configFile} --vardir /var/lib/glpi-agent/var --daemon --no-fork";
> +        DynamicUser = true;
> +        Restart = "on-failure";
> +        StateDirectory = "glpi-agent";
> +        ConfigurationDirectory = "glpi-agent";

Are all of these actually used? I doubt it.
