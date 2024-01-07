From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Sun, 07 Jan 2024 21:00:54 +0000
Message-ID: <270475.rc1444071916@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408054758@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408054758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1444071916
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

Technically we could do this to not even generate malformed config Files, but I don't think the effort is worth it.
```diff
-       // (mapAttrs'
+       // optionalAttrs ((builtins.elemAt (splitString ":" cfg.repository) 0) == "rclone") 
+       ((mapAttrs'
         (name: value:
           nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
         )
         cfg.rcloneOptions)
       // optionalAttrs (cfg.rcloneConfigFile != null) {
         RCLONE_CONFIG = cfg.rcloneConfigFile;
       }
       // (mapAttrs'
         (name: value:
           nameValuePair (rcloneAttrToConf name) (toRcloneVal value)
         )
-         cfg.rcloneConfig);
+         cfg.rcloneConfig));
```
(Untested)
