From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: add test for nested paths
Date: Tue, 19 Nov 2024 13:41:55 +0000
Message-ID: <357271.rc1848389671@nixpkgs.nixlore.dev>
In-Reply-To: <357271.patch.c2428b8e76de@nixpkgs.nixlore.dev>
References: <357271@nixpkgs.nixlore.dev> <357271.patch.c2428b8e76de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357271#discussion_r1848389671
X-GitHub-Login: GetPsyched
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

Given the errors me and @fricklerhandwerk saw on the built output, I think removing these lines might need some more thought. Which is why I hope @pennae can show some light on this.
