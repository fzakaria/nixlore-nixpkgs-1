From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Thu, 23 Jan 2025 15:36:28 +0000
Message-ID: <374017.rc1927188616@nixpkgs.nixlore.dev>
In-Reply-To: <374017.rc1926738670@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.rc1926738670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1927188616
X-GitHub-Login: rorosen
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

True, I added a warning that lists the conflicts.
