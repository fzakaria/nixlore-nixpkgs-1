From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sat, 14 Dec 2024 22:28:01 +0000
Message-ID: <309327.rc1885409679@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1885409679
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/update.sh b/pkgs/by-name/ol/olympus/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +
> +run=$(api pipelines/$pipeline_id/runs/$run_id)
> +commit=$(echo "$run" | jq -r '.resources.repositories.self.version')
> +version=$(echo "$run" | jq -r '.name')
> +update-source-version $attr $version --rev=$commit
> +
> +"$(nix-build --attr $attr.fetch-deps --no-out-link)"
> +nixfmt $(dirname $nix_file)/deps.nix # NixOS/nixpkgs#358025

Remove the `nixfmt` call because #361579 has been merged.
