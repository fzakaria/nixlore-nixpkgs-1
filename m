From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Thu, 17 Jul 2025 01:34:16 +0000
Message-ID: <424934.rc2211951519@nixpkgs.nixlore.dev>
In-Reply-To: <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2211951519
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
> @@ -0,0 +1,113 @@
> [...]
> +  startCLIList =
> +    [
> +      (lib.getExe cfg.package)
> +    ]
> +    ++ lib.optionals (cfg.remoteWrite.url != null) [
> +      "-remoteWrite.url=${cfg.remoteWrite.url}"
> +      "-remoteWrite.tmpDataPath=%C/vlagent/remote_write_tmp"
> +    ]

See below
```suggestion
    ]
    ++ lib.optional (cfg.remoteWrite.maxDiskUsagePerUrl != null) "-remoteWrite.maxDiskUsagePerUrl=${cfg.remoteWrite.maxDiskUsagePerUrl}"
```
