From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: Display relevant source for errors
Date: Fri, 13 Jun 2025 00:31:05 +0000
Message-ID: <416302.rc2143964557@nixpkgs.nixlore.dev>
In-Reply-To: <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
References: <416302@nixpkgs.nixlore.dev> <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416302#discussion_r2143964557
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -537,22 +542,37 @@ def _block_titles(block: str) -> Callable[[markdown_it.MarkdownIt], None]:
> [...]
> -                    raise RuntimeError(f"found {block} without title in line {token.map[0] + 1}")
> -                in_example.append(True)
> +                    raise SrcError(
> +                        src=state.src,
> +                        description=f"found {block} without title",
> +                        token=token,
> +                    )
> +                in_example.append(token)

By tracking the whole block token, we can show the user where the parser thinks the block starts and stops, making it a lot clearer when they're missing a delimiter.
