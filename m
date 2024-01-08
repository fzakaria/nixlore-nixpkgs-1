From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Mon, 08 Jan 2024 08:31:55 +0000
Message-ID: <270475.rc1444284646@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408054758@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408054758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1444284646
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

I do think something should be done though. `builtins.elem [ "x" ] 1` throws an error, and `/data` (which after `splitString 1` results in `[ "/data" ]`) should be a valid configuration [according to the docs](https://github.com/ngosang/restic-exporter#configuration). The current code would prevent people from setting such a configuration.

Maybe we could set a bogus value to be ignored by the program, in case the repo name is not prefixed by rclone?

```nix
rcloneRemoteName = if lib.hasPrefix "rclone" cfg.repository
  then builtins.elemAt (splitString ":" cfg.repository) 1
  else "IGNORE";
```
