From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 08:12:41 +0000
Message-ID: <357383.rc1849811695@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849085284@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849085284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1849811695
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

Being fancy could for instance mean inserting alphabetically at the first instance, i.e. start from empty dict, `for key, value in iterate(redirects)` and insert when `identifier > key`, then iterating over the rest of the keys and insert those. Just as you do in the `add_new_redirects` helper.

Otherwise we can of course append-only, and just define this file to only be read by humans to take note of the diff (most checks should be automatic anyway).
