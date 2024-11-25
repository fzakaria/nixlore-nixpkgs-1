From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: add test for nested paths
Date: Mon, 25 Nov 2024 20:48:14 +0000
Message-ID: <357271.rc1857326933@nixpkgs.nixlore.dev>
In-Reply-To: <357271.rc1848389671@nixpkgs.nixlore.dev>
References: <357271@nixpkgs.nixlore.dev> <357271.rc1848389671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357271#discussion_r1857326933
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -542,8 +542,8 @@ def _parse(self, src: str, *, auto_id_prefix: None | str = None) -> list[Token]:
>                  raise RuntimeError(f"redirection target {into} in line {token.map[0] + 1} is empty!")
>              # we use blender-style //path to denote paths relative to the origin file
>              # (usually index.html). this makes everything a lot easier and clearer.
> -            if not into.startswith("//") or '/' in into[2:]:
> -                raise RuntimeError("html:into-file must be a relative-to-origin //filename", into)
> +            # if not into.startswith("//") or '/' in into[2:]:
> +            #     raise RuntimeError("html:into-file must be a relative-to-origin //filename", into)

neither the leading `//` nor the no-directories check are technically *necessary*. we chose the `//` prefix to signify that paths are relative to the root of the project (stole that from blender), and the no-directories rule to make generation easier while we weren't using any. it'd make sense to keep `//` prefixes to signify "relative to the output root" and still disallow relative paths as there's no strong correspondence between md files and generated html.
