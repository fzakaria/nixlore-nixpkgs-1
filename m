From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:00:39 +0000
Message-ID: <283768.rc1469635143@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469577999@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469577999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469635143
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +        requires = [ "netmaker-configure.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig.EnvironmentFile = cfg.environmentFiles;
> +        serviceConfig.WorkingDirectory = cfg.dataDir;
> +        serviceConfig.ExecStart = "${lib.getExe cfg.package} -c ${cfg.config}";
> +        serviceConfig.ExecStartPost = pkgs.writeShellScript "configure-nmctl" ''
> +          export HOME=/root

I don't like it either, but people might expect `nmctl` to work out of the box, because it is part of the default non-NixOS installation https://github.com/gravitl/netmaker/blob/b9563fbff45dcd1fef459fc23a79b7ea6dea7cbe/scripts/nm-quick.sh#L172-L193
