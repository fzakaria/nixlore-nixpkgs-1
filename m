From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Mon, 01 Apr 2024 19:52:37 +0000
Message-ID: <300309.rc1546782204@nixpkgs.nixlore.dev>
In-Reply-To: <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1546782204
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -645,7 +669,12 @@ def _run_cli_manpage(args: argparse.Namespace) -> None:
>  
>  def _run_cli_commonmark(args: argparse.Namespace) -> None:
>      with open(args.manpage_urls, 'r') as manpage_urls:
> -        md = CommonMarkConverter(json.load(manpage_urls), revision = args.revision)
> +        md = CommonMarkConverter(json.load(
> +            manpage_urls),

```suggestion
        md = CommonMarkConverter(
            json.load(manpage_urls),
```
