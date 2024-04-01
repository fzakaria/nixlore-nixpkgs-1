From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Mon, 01 Apr 2024 19:50:59 +0000
Message-ID: <300309.rc1546780919@nixpkgs.nixlore.dev>
In-Reply-To: <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1546780919
X-GitHub-Login: pennae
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

that's the same table as xml uses, duplicated. it's not a great transform to begin with, we should be applying something more like url-encoding instead (but see later comments for that also).
