From: "Cyclic4179" <Cyclic4179@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: in document html links broken when reading local
Date: Wed, 28 May 2025 19:38:42 +0000
Message-ID: <388528.c2917413725@nixpkgs.nixlore.dev>
In-Reply-To: <388528@nixpkgs.nixlore.dev>
References: <388528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388528#issuecomment-2917413725
X-GitHub-Login: Cyclic4179
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduced a second file that was referenced in the redirects, this forces `nixos-render-docs` to include the path in the hrefs (as otherwise cross-file links wont work). The same happens with the nixos-manual, but in contrast to the nixpkgs-manual, the `index.html` is not renamed to `manual.html`.

See [here in `nixos-render-docs`](https://github.com/NixOS/nixpkgs/blob/96ec055edbe5ee227f28cdbc3f1ddf1df5965102/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py#L668-L682) for how the decision is made (with `drop_target=True`, the path is omitted in the hrefs).
