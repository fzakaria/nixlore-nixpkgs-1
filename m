From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Wed, 11 Jun 2025 12:12:19 +0000
Message-ID: <413330.rc2139974662@nixpkgs.nixlore.dev>
In-Reply-To: <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2139974662
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +          exit 1
> +        fi
> +
> +        echo "Downloading FMOD Studio..."
> +        curl -k --fail --location --output "$out" "$download_url"
> +      '';
> +
> +      phases = [ "buildPhase" ];

Setting phases is not recommended (and maybe even deprecated?), use `dontConfigure`, `dontTest`, etc
