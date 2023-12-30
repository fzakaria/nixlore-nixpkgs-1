From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 10:36:20 +0000
Message-ID: <277459.rc1438550705@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438465330@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438465330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438550705
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      export HOME=$(mktemp -d)
> +      yarn --offline run build
> +
> +      mkdir -p $out/dist
> +      cp -r dist/** $out/dist
> +    '';
> +
> +    distPhase = "true";

Do you mean the `$out/dist` path that everything gets copied to in the `installPhase`? That folder will still exist if you disable the dist phase - right now, the dist phase is overridden to be a no-op.
