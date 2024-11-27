From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 14:16:40 +0000
Message-ID: <357383.rc1860746564@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860746564
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -47,23 +47,49 @@ def __str__(self):
> [...]
> -""") # TODO: add tooling in the development shell to do that automatically and point to that command
> +
> +    Added new content?
> +        redirects add-content <identifier> <path>
> +
> +    Moved existing content to a different output path?
> +        redirects move-content <identifier> <path>
> +

Found an unspecified requirement: nrd will complain if you rename an identifier but don't also rename references. It would be *very* helpful if this helper tool also did something akin to
```bash
sed -i 's/<old>/<new>/g' **/*
```
but that needs a bit of smarts, because we have to capture old identifiers correctly (e.g. naively inserting `foo` and `foo2` after already having renamed the "tag" location of `foo` but not the "ref" locations, will produce `foo22` at the "tag").

So this is not blocking for this PR. You would get the identifier errors by nrd already, so this change doesn't make it strictly worse. It may mess with expectations though, because one may think such a command will just do the Right Thing for you already.
