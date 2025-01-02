From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `nixos-render-docs`: Support explicit anchors in markdown for optional compatibility with the HTML renderer
Date: Thu, 02 Jan 2025 20:57:21 +0000
Message-ID: <370352.rc1901254774@nixpkgs.nixlore.dev>
In-Reply-To: <370352.patch.9e0b42e0f789@nixpkgs.nixlore.dev>
References: <370352@nixpkgs.nixlore.dev> <370352.patch.9e0b42e0f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370352#discussion_r1901254774
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -490,9 +505,30 @@ def _build_cli_manpage(p: argparse.ArgumentParser) -> None:
> [...]
> +        choices = [style.value for style in AnchorStyle],
> +        help = "(default: %(default)s) Anchor style to use for links to options. \nOnly none is standard CommonMark."
> +    )
> +    p.add_argument('--anchor-prefix',
> +        required=False,
> +        default="",
> +        help="(default: no prefix) String to prepend to anchor ids. Not used when anchor style is none."
> +    )

@traxys recently patched nixos-render-docs in nixvim to allow us to both parse and render GFM admonitions, to be compatible with mdbook.

- https://github.com/nix-community/nixvim/pull/2213
- https://github.com/nix-community/nixvim/pull/2218
- https://github.com/nix-community/nixvim/pull/2221

Would this PR set a precedent for us to upstream this kinda markdown extension support, gated behind an "admonitions style" flag?
