From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Thu, 02 Jan 2025 20:13:17 +0000
Message-ID: <300309.rc1901225349@nixpkgs.nixlore.dev>
In-Reply-To: <300309.rc1546780919@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.rc1546780919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1901225349
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -410,12 +410,30 @@ def finalize(self) -> str:
> [...]
> +    ord('<'): ord('_'),
> +    ord(' '): ord('_'),
> +    ord('>'): ord('_'),
> +    ord('['): ord('_'),
> +    ord(']'): ord('_'),
> +    ord(':'): ord('_'),
> +    ord('"'): ord('_'),
> +}

It now reuses that routine. I agree it's not a great transform, lacking injectivity, but it's the one that's been used all this time in DocBook and HTML option docs.
A better transform could be added by extending the enum in https://github.com/NixOS/nixpkgs/pull/370352, if anyone wants or needs that.
