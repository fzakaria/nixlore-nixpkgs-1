From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Fri, 15 Nov 2024 01:39:08 +0000
Message-ID: <355652.rc1843084325@nixpkgs.nixlore.dev>
In-Reply-To: <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1843084325
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
> @@ -1,28 +1,55 @@
> [...]
> -
> -    install -Dm644 */*.otf IBM-Plex-Sans-JP/unhinted/* -t $out/share/fonts/opentype
> -
> +    for src in $srcs; do
> +      for f in $src/fonts/complete/otf/{hinted/,}*.otf; do
> +        install -Dm644 $f -t $out/share/fonts/opentype
> +      done
> +    done

```suggestion
  for f in $srcs/*/fonts/complete/otf/{hinted/,}*.otf; do
    install -Dm644 $f -t $out/share/fonts/opentype
  done
```
Shouldn't this work without nesting?
