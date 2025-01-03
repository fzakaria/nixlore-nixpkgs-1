From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:46:30 +0000
Message-ID: <369283.rc1902068363@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902068363
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,46 @@
> [...]
> +          for path in $(find $out -type l); do
> +            mv $path $TYPST_LIB
> +          done
> +
> +          cp -r ${typst}/share $out/share
> +          mkdir -p $out/bin
> +
> +          makeWrapper "${typst}/bin/typst" "$out/bin/typst" --set XDG_CACHE_HOME $_XDG_CACHE_HOME

I would not alter XDG_CACHE_HOME, even while reducing its scope in a makeWrapper. Typst has an option to specify the package directory, I would definitely use that instead of an environment variable.

Also, I would use `lib.getExe` to get the path to the Typst binary.
