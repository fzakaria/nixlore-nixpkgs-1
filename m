From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sun, 10 Nov 2024 14:53:34 +0000
Message-ID: <353513.rc1835714659@nixpkgs.nixlore.dev>
In-Reply-To: <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835714659
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -318,6 +321,7 @@ def _file_header(self, toc: TocEntry) -> str:
>                       for style in self._html_params.stylesheets)),
>              "".join((f'<script src="{html.escape(script, True)}" type="text/javascript"></script>'
>                       for script in self._html_params.scripts)),
> +            f'<script type="text/javascript">{self._redirects.get_redirect_script(toc.target.path)}</script>',

This embeds `2.3M` of redirect texts into the index.html. Potentially more in the future, when people start to extend the map file.

Better:

`<script type="module" src="path/to/script.js"></script>` (generate a file, instead of inlining 2.3 MB, which is pretty bad for loading time)

This allows the browser to load the script seperate from the content. Javascript-modules are supported across all major browser. This also gives us the possibility in the future to only load the file if we detect a user coming from an old anchor.
