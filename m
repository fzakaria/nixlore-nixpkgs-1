From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: Display relevant source for errors
Date: Fri, 13 Jun 2025 00:59:26 +0000
Message-ID: <416302.rc2144006590@nixpkgs.nixlore.dev>
In-Reply-To: <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
References: <416302@nixpkgs.nixlore.dev> <416302.patch.014ca1cc3d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416302#discussion_r2144006590
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -44,14 +45,18 @@ def convert(self, infile: Path, outfile: Path) -> None:
>      def _postprocess(self, infile: Path, outfile: Path, tokens: Sequence[Token]) -> None:
>          pass
>  
> -    def _handle_headings(self, tokens: list[Token], *, on_heading: Callable[[Token,str],None]) -> None:
> +    def _handle_headings(self, tokens: list[Token], *, src: str, on_heading: Callable[[Token,str],None]) -> None:

Most of the diff is like this: passing the `src` around so we can access it in the exceptions and replacing `RuntimeError` with `SrcError`.

If you'd like, I can split it so that this PR only replaces one `raise` and move the rest of these changes to a subsequent PR.
