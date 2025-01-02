From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Thu, 02 Jan 2025 20:17:24 +0000
Message-ID: <300309.rc1901227902@nixpkgs.nixlore.dev>
In-Reply-To: <300309.rc1546785247@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.rc1546785247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1901227902
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -437,11 +455,15 @@ def _decl_def_entry(self, href: Optional[str], name: str) -> list[str]:
>      def _decl_def_footer(self) -> list[str]:
>          return []
>  
> +    def make_id (self, loc: list[str]) -> str:
> +        return '.'.join([to_id(x) for x in loc])

Compatibility is my explicit goal with the `legacy` anchor style. I think I've done a good job at reusing existing code in https://github.com/NixOS/nixpkgs/pull/370352. A line of code like this is unavoidable for that. Better anchor styles can be added, as mentioned.
