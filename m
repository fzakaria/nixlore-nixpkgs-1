From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Thu, 17 Jul 2025 01:31:02 +0000
Message-ID: <424934.rc2211949073@nixpkgs.nixlore.dev>
In-Reply-To: <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2211949073
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +        `vlagent` is a tiny agent which helps you collect logs from various sources and store them in VictoriaLogs .
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "vlagent" { };
> +
> +    remoteWrite = {

May be maxDiskUsagePerUrl could be put in the module options ? I believe it is quite useful
```suggestion
    remoteWrite = {
      maxDiskUsagePerURL = mkOption {
        default = null;
        type = nullOr str;
        description = ''
          The maximum file-based buffer size in bytes. Supports the following optional suffixes for size values: KB, MB, GB, TB, KiB, MiB, GiB, TiB.

          See docs for more infomations: <https://docs.victoriametrics.com/vlagent.html#advanced-usage>
        '';
      };
```
