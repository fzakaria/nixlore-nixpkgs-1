From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 12:10:03 +0000
Message-ID: <369283.rc1903257854@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1902068363@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1902068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903257854
X-GitHub-Login: cherrypiejam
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

Sorry, my mistake, didn't read the source through --- apparently they refactored their args structs in the new release. Regardless, I overloaded the `TYPST_PACKAGE_CACHE_PATH` instead for two reasons: 1) the cli flag counterpart is a subcommand only for compile; 2) overloading the cache path makes room for people who want to use it in a nix shell and can still use a local path for developing (they could wrap local packages in nix package expressions instead, but more options)
