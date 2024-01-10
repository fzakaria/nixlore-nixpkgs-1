From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Wed, 10 Jan 2024 20:56:30 +0000
Message-ID: <270475.rc1447958945@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408054758@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408054758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1447958945
X-GitHub-Login: h7x4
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

> [...] the error would only be thrown when you set useless rclone Settings.

Right, that makes sense. Then I won't block this anymore. Feel free to mark as resolved.
