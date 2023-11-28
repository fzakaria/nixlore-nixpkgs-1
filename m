From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:20:23 +0000
Message-ID: <270475.rc1408038489@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408038489
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -0,0 +1,114 @@
> [...]
> +        )
> +        cfg.rcloneOptions) // optionalAttrs (cfg.rcloneConfigFile != null) {
> +        RCLONE_CONFIG = cfg.rcloneConfigFile;
> +      } // optionalAttrs (cfg.rcloneConfig != null) (mapAttrs'
> +        (name: value:
> +          nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
> +        )
> +        cfg.rcloneConfig);

Ref comment about `rcloneOptions` and `rcloneConfig` types

```suggestion
        RCLONE_CONFIG = mkIf (cfg.rcloneConfigFile != null) cfg.rcloneConfigFile;
      }
      //
      (mapAttrs' (name: value:
        nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
      ) cfg.rcloneOptions)
      // 
      (mapAttrs' (name: value:
        nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
      ) cfg.rcloneConfig);
```
