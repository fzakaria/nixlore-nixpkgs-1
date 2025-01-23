From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Thu, 23 Jan 2025 10:27:50 +0000
Message-ID: <374017.rc1926738670@nixpkgs.nixlore.dev>
In-Reply-To: <374017.patch.d3cd8299b44e@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.patch.d3cd8299b44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1926738670
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -450,6 +688,53 @@ in
> [...]
> +              spec.timeout = "60s";
> +            };
> +          };
> +        }
> +      '';
> +      description = ''
> +        Auto deploying Helm charts that are installed by the k3s Helm controller. Avoid to use
> +        attribute names that are also used in the [](#opt-services.k3s.manifests) and

thought: it would be nice an assert to check there are not these kind of conflicts
