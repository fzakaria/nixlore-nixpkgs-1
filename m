From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: Display relevant source for errors
Date: Fri, 13 Jun 2025 00:56:58 +0000
Message-ID: <416302.rc2144004413@nixpkgs.nixlore.dev>
In-Reply-To: <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
References: <416302@nixpkgs.nixlore.dev> <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416302#discussion_r2144004413
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -89,35 +94,46 @@ def set_token_ident(token: Token, ident: str) -> None:
> [...]
>          token.meta['include-args'] = args
>  
> -    def _parse_included_blocks(self, token: Token, block_args: dict[str, str]) -> None:
> +    def _parse_included_blocks(self, src: str, token: Token, block_args: dict[str, str]) -> None:
>          assert token.map
>          included = token.meta['included'] = []
> -        for (lnum, line) in enumerate(token.content.splitlines(), token.map[0] + 2):
> +        for (lnum, line) in enumerate(token.content.splitlines(), token.map[0] + 1):

The offset here (`token.map[0] + 2`) was off by one and causing the wrong line to get highlighted in the include blocks. Pretty good evidence the line numbers on their own weren't very helpful!
