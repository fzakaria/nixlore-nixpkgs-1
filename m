From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Tue, 19 Nov 2024 21:45:32 +0000
Message-ID: <357383.rc1849096110@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849085284@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849085284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849096110
X-GitHub-Login: GetPsyched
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

Inserting alphabetically is what I tried first; and I got a diff as big as the file itself. Neither redirect JSONs are sorted by alphabet, I think it's in the order identifiers were found in.

I'm open to enforcing some sorting here, but alphabetic *seems* off the table (unless we want to merge a separate PR on sorting it first -- causing practically unresolvable merge conflicts on all PRs that update the JSON).
If not alphabetical, then what type of sorting can we do?
