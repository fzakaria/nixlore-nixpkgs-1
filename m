From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Fri, 01 Nov 2024 01:54:29 +0000
Message-ID: <303320.rc1825344674@nixpkgs.nixlore.dev>
In-Reply-To: <303320.patch.d174bf438b1d@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev> <303320.patch.d174bf438b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#discussion_r1825344674
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
> @@ -0,0 +1,79 @@
> [...]
> +      description = "Glances";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "root";
> +        ExecStart = "${cfg.package}/bin/glances --port ${toString cfg.port} ${escapeShellArgs cfg.commandlineArgs}";

`getExe` would be more appropriate no?
also `utils.escapeSystemdExecArgs`
