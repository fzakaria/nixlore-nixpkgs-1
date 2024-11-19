From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: add test for nested paths
Date: Tue, 19 Nov 2024 13:45:16 +0000
Message-ID: <357271.rc1848394617@nixpkgs.nixlore.dev>
In-Reply-To: <357271.rc1848389671@nixpkgs.nixlore.dev>
References: <357271@nixpkgs.nixlore.dev> <357271.rc1848389671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357271#discussion_r1848394617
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

For context as to why these two lines are relevant, is that we're adding in output paths using the [`html:into-file`](https://github.com/NixOS/nixpkgs/blob/63839c6b9a84a85ffc167c4f9c9966510f1d00b3/nixos/doc/manual/manual.md?plain=1#L50-L52) syntax. But this only works as long as the file path does not have `/` in it; meaning no sub-paths.
