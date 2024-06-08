From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sat, 08 Jun 2024 20:13:12 +0000
Message-ID: <318306.rc1632102537@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632080813@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632080813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632102537
X-GitHub-Login: flokli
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

Good point! I made this default to `/etc/alloy`, and updated the descriptions and `reloadTrigger` to suggest putting a `config.alloy` file in there.
