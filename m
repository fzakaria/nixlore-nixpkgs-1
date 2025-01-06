From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 06 Jan 2025 22:16:37 +0000
Message-ID: <369283.rc1904692764@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1904632384@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1904632384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1904692764
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,42 @@
> [...]
> +          for path in $(find $out -type l); do
> +            mv $path $TYPST_LIB_DIR/preview
> +          done
> +
> +          cp -r ${typst}/share $out/share
> +          mkdir -p $out/bin
> +
> +          makeWrapper "${lib.getExe typst}" "$out/bin/typst" --set TYPST_PACKAGE_CACHE_PATH $TYPST_LIB_DIR

Please see my comment above
