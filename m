From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Sat, 10 Feb 2024 14:02:50 +0000
Message-ID: <287582.rc1485123244@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1485123244
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,123 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = mdDoc ''
> +        Path to file for logging. Leave empty to use STDOUT
> +      '';
> +    };
> +
> +    debug = mkEnableOption "Enable debug logging";

`mkEnableOption` can be a bit surprising - it automatically prepends *Whether to enable* before the string. This would then become "Whether to enable Enable debug logging".

```suggestion
    debug = mkEnableOption "debug logging";
```
