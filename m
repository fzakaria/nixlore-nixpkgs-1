From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 17:55:46 +0000
Message-ID: <270475.rc1408163703@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408054758@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408054758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408163703
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -0,0 +1,114 @@
> [...]
> +    } // optionalAttrs (cfg.environmentFile != null) {
> +      EnvironmentFile = cfg.environmentFile;
> +    };
> +    environment =
> +      let
> +        rcloneRemoteName = builtins.elemAt (splitString ":" cfg.repository) 1;
> +        rcloneAttrToOpt = v: "RCLONE_" + toUpper (builtins.replaceStrings [ "-" ] [ "_" ] v);
> +        rcloneAttrToConf = v: "RCLONE_CONFIG_" + toUpper (rcloneRemoteName + "_" + v);

This is honestly just copy-pasted code, and as I don't use rclone, I wouldn't even be opposed to removing the corresponding options entirely.
