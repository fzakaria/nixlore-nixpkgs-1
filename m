From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 10:14:41 +0000
Message-ID: <277459.rc1438543999@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438465330@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438465330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438543999
X-GitHub-Login: tengkuizdihar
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

need the dist phase because /dist will be used later by buildRustPackage in preConfigure
