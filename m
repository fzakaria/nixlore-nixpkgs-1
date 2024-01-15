From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs: cannot render commonmark
Date: Mon, 15 Jan 2024 12:15:34 +0000
Message-ID: <280514.c1892060968@nixpkgs.nixlore.dev>
In-Reply-To: <280514@nixpkgs.nixlore.dev>
References: <280514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280514#issuecomment-1892060968
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that become something like that?

pretty much, yep. we'd suggest using `sec-functions-` as the id prefix though ;)



> Could you point me to the right file where the id generation would happen?

you'll probably want to expand on [this infrastructure](https://github.com/NixOS/nixpkgs/blob/a382cd09c265d1951c3ea6c7a1de61d8318b1353/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py#L22) with a global namespaces that's handled in the base converter `_parse_include_blocks` (in this case). might be sufficient to do some postprocessing right there and assign ids where none are given explicitly.
