From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-smartctl-exporter: fix NVMe scanning
Date: Wed, 11 Sep 2024 22:02:03 +0000
Message-ID: <333961.rc1755731403@nixpkgs.nixlore.dev>
In-Reply-To: <333961.patch.bf286053f9ca@nixpkgs.nixlore.dev>
References: <333961@nixpkgs.nixlore.dev> <333961.patch.bf286053f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333961#discussion_r1755731403
X-GitHub-Login: eduarrrd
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

Let's name it `smartctl-exporter-access` instead. Nothing about the group is NVME specific except that the ACL just happens to be set for NVME control devices.
