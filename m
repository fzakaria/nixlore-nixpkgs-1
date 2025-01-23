From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Thu, 23 Jan 2025 15:58:13 +0000
Message-ID: <374017.rc1927226784@nixpkgs.nixlore.dev>
In-Reply-To: <374017.rc1926742201@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.rc1926742201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1927226784
X-GitHub-Login: rorosen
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

I think this is a great idea, especially with the `autoDisable` option! The same logic could also be applied to `manifests`. However, this PR already has a pretty large diff and if the autoDisable flag also affects manifests, which I think it should, it's more things packed into this PR. I created an [issue](https://github.com/NixOS/nixpkgs/issues/376161) to add the `autoDisable` flag in a future PR.
