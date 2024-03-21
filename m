From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix code to generate links for headings in the manual
Date: Thu, 21 Mar 2024 10:50:15 +0000
Message-ID: <297687.rc1533645566@nixpkgs.nixlore.dev>
In-Reply-To: <297687.patch.cf94a85e99cb@nixpkgs.nixlore.dev>
References: <297687@nixpkgs.nixlore.dev> <297687.patch.cf94a85e99cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297687#discussion_r1533645566
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/html.py
> @@ -181,7 +181,9 @@ def heading_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
>          if hstyle:
>              hstyle = f'style="{escape(hstyle, True)}"'
>          if anchor := cast(str, token.attrs.get('id', '')):
> -            anchor = f''
> +            anchor = f'id="{escape(anchor, True)}"'
> +        else:
> +            anchor = ''

this bit is implied by the `''` default in the get.
