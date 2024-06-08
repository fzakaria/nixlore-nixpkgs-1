From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sat, 08 Jun 2024 17:48:43 +0000
Message-ID: <318306.rc1632080813@nixpkgs.nixlore.dev>
In-Reply-To: <318306.r2105895795@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.r2105895795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632080813
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +  options.services.grafana-alloy = {
> +    enable = mkEnableOption "grafana-alloy";
> +
> +    package = mkPackageOption pkgs "grafana-alloy" { };
> +
> +    configPath = mkOption {
> +      type = lib.types.path;
> +      default = "/etc/grafana-alloy";

This should probably be /etc/alloy to keep in line with upstream packaging. Or specifically /etc/alloy/config.alloy
