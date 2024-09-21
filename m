From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Sat, 21 Sep 2024 18:44:44 +0000
Message-ID: <332580.c2365284747@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2365284747
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also happens with ruby: https://github.com/tree-sitter/tree-sitter-ruby/blob/a66579f70d6f50ffd81a16fc3d3358e2ac173c88/queries/highlights.scm#L4

Looks like I found the issue

https://github.com/nvim-treesitter/nvim-treesitter/blob/929ca9c76ee20bb27cffbde4ee90583b6c54d616/queries/jsonnet/locals.scm#L27

Also, here is what `is-not` does: https://github.com/tree-sitter/tree-sitter/blob/4f0d463d49a3f1f2a6eaa75ecc284a5719aad94e/docs/section-4-syntax-highlighting.md?plain=1#L242

Solution for ruby would be to use grammars from `nvim-treesitter` org instead of `tree-sitter/tree-sitter-ruby`. Probably for Nix it would be the same.

Don't know how this could be done, and would love to hear what @figsoda has to say about this. Also, cannot work on a PR rn, so feel free to create one.
