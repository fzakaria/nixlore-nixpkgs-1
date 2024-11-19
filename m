From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Tue, 19 Nov 2024 21:34:56 +0000
Message-ID: <357383.rc1849085284@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849085284
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,86 @@
> [...]
> +from pathlib import Path
> +
> +
> +def add_new_identifier(redirects: dict[str, list[str]], identifier: str, path: str) -> dict[str, list[str]]:
> +    if anchor in redirects:
> +        print("The identifier in the given element already exists.")
> +        exit(1)
> +    redirects[anchor] = [args.element]

Do we want to enforce some sorting here? Python dicts are internally ordered by insertion, which also translates to the JSON output unless overridden. We may or may not want to be slightly fancy here, and e.g. insert alphabetically. WDYT?
