From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 03:03:31 +0000
Message-ID: <369283.rc1903187218@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1902068363@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1902068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903187218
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

Specifying the package directory isn't an option in v0.12.0, which is the latest release and the one used by this nixpkgs. I'll update it to use their specific flag once they have it available in their next release. On the other hand, `XDG_CACHE_HOME`, by definition, should only store non-essential (cached) data that should not impact the program's logical behavior. I thus would argue this is safe for two reasons: 1) as you mentioned, this is scoped only to the Typst binary. 2) Even if this causes a problem, it is the program misusing this directory

Have fixed the binary path with `lib.getExe`
