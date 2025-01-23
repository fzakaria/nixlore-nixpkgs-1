From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Thu, 23 Jan 2025 10:30:20 +0000
Message-ID: <374017.rc1926742201@nixpkgs.nixlore.dev>
In-Reply-To: <374017.patch.d3cd8299b44e@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.patch.d3cd8299b44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1926742201
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -20,110 +20,347 @@ let
> [...]
> +        enable = lib.mkOption {
> +          type = lib.types.bool;
> +          default = true;
> +          example = false;
> +          description = ''
> +            Whether to enable the installation of this Helm chart. Note that setting
> +            this option to `false` will not uninstall the chart from the cluster, if
> +            it was previously installed. Please use the the `--disable` flag or `.skip`

idea: what if we, instead, add the chart to `--disable` when `enable = false`? This way, we could achieve complete declarativeness with this feature (even if it's not the default behavior for upstream k3s itself).

We could have an extra option for that called `autoDisable` that, if true and enable is false, then adds that flag.
