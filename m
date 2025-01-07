From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Tue, 07 Jan 2025 07:36:32 +0000
Message-ID: <361759.rc1905019454@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1904966835@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1904966835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1905019454
X-GitHub-Login: liberodark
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

Hi,
Need to check that by default glpi-agent need to run as root.
So this is for production module and i need to be sure that work correctly without regression.
PS : Thank you for your review.

Best Regards
