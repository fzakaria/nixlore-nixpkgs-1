From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Sun, 07 Jan 2024 20:55:21 +0000
Message-ID: <270475.rc1444071119@nixpkgs.nixlore.dev>
In-Reply-To: <270475.rc1408054758@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.rc1408054758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1444071119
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

I think part of the confusion here is when the `rclone` settings are relevant.

Restic uses rcloe only if you provide it with a Repo URL in the following Format `rclone:<remote>:<path>`, so `rcloneRemoteName` would only extract `<remote>`.

For all other Backends (Rest `rest:http://host:8000/`, S3 `s3:s3.amazonaws.com/bucket_name`, ...) the rclone settings are ignored
