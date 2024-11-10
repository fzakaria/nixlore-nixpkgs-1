From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sun, 10 Nov 2024 19:48:21 +0000
Message-ID: <353513.rc1835769098@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1835714659@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1835714659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835769098
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -318,6 +321,7 @@ def _file_header(self, toc: TocEntry) -> str:
>                       for style in self._html_params.stylesheets)),
>              "".join((f'<script src="{html.escape(script, True)}" type="text/javascript"></script>'
>                       for script in self._html_params.scripts)),
> +            f'<script type="text/javascript">{self._redirects.get_redirect_script(toc.target.path)}</script>',

It does not embed `2.3M` of redirects into `index.html`. We only send in redirects that actually exist, not everything from `redirects.json` as is. See [`get_client_redirects()`](https://github.com/GetPsyched/nixpkgs/blob/dca60b3027d630732e2670b92b7cc13622c0939b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py#L143-L154)

That said, I agree with you on the inline vs. module JS suggestion, I will make that change.
