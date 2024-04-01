From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Mon, 01 Apr 2024 19:55:33 +0000
Message-ID: <300309.rc1546785247@nixpkgs.nixlore.dev>
In-Reply-To: <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1546785247
X-GitHub-Login: pennae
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

that's not necessarily a unique transform any more if any module chooses to use a `.` in its keys. existing code gets a pass on this by virtue if being inherited bad behavior, new code should not make such mistakes if at all possible.
