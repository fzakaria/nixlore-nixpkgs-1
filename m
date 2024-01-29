From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:56:26 +0000
Message-ID: <283768.rc1469555296@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ff60b7f111ff@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ff60b7f111ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469555296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker-generate-config.sh b/nixos/modules/services/networking/netmaker/netmaker-generate-config.sh
> @@ -0,0 +1,81 @@
> [...]
> +  for file in "${envFiles[@]}"; do
> +    if test -e "${file}"; then
> +      # shellcheck disable=SC1090
> +      . "${file}"
> +    fi
> +  done
> +  set +a
> +}

If we run this inside a systemd unit which has the EnvironmentFile file set, we have those variables already in scope.
