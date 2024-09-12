From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-smartctl-exporter: fix NVMe scanning
Date: Thu, 12 Sep 2024 06:22:10 +0000
Message-ID: <333961.rc1756201039@nixpkgs.nixlore.dev>
In-Reply-To: <333961.rc1755731403@nixpkgs.nixlore.dev>
References: <333961@nixpkgs.nixlore.dev> <333961.rc1755731403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333961#discussion_r1756201039
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -236,9 +236,17 @@ let
> [...]
> -        "${name}-exporter" = {};
> -      });
> +      users.groups = mkMerge [
> +        (mkIf (conf.group == "${name}-exporter" && !enableDynamicUser) {
> +          "${name}-exporter" = {};
> +        })
> +        (mkIf (name == "smartctl") {
> +          "smartctl-exporter-nvme-access" = {};

Ok, done.
