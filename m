From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: handle specially-named tree-sitter grammars
Date: Sun, 23 Feb 2025 17:11:08 +0000
Message-ID: <383937.c2676992769@nixpkgs.nixlore.dev>
In-Reply-To: <383937@nixpkgs.nixlore.dev>
References: <383937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383937#issuecomment-2676992769
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `withPlugins` modified by that PR is not used here.

OK, I don't think I explained the issue very well.

You're right that we're not using `withPlugins` here; my point in linking https://github.com/NixOS/nixpkgs/commit/46232128d2635dcc1852f1bf163412b695d93ff7 was to stress that Neovim expects the `LANG` portion (and only that portion) of `tree-sitter-LANG` to have underscores instead of hyphens.

I should probably have linked https://github.com/NixOS/nixpkgs/pull/181195#issue-1301704933 instead, where `language` was explicitly set to be `"markdown_inline"` with an underscore (and not necessarily to placate Neovim).

> I do not think this commit has anything to do the [issue](https://github.com/NixOS/nixpkgs/issues/348933) this PR tries to solve

In #348933, the OP noted `However, some are missing, in particular libtree-sitter-markdown-inline.so does not appear.`, which this PR fixes; in the `ls` output he posted, he had only `libmarkdown_inline.so` (this since-merged https://github.com/NixOS/nixpkgs/pull/360388 would change that to `libtree-sitter-markdown_inline.so`, which would still not satisfy Emacs due to `markdown-ts-mode`'s definition invoking `(treesit-parser-create 'markdown-inline)` with the hyphenated `markdown-inline`).

> However, it looks more like an upstream (Emacs or markdown_inline tree-sitter) issue. Can it be reproduced without Nixpkgs?

The upstream naming `markdown_inline` [seems to be intentional](https://github.com/tree-sitter-grammars/tree-sitter-markdown/blob/192407ab5a24bfc24f13332979b5e7967518754a/tree-sitter.json#L31):

```json
    {
      "name": "markdown_inline",
      "camelcase": "MarkdownInline",
      "scope": "text.markdown_inline",
      "path": "tree-sitter-markdown-inline",
      "highlights": "tree-sitter-markdown-inline/queries/highlights.scm",
      "injections": "tree-sitter-markdown-inline/queries/injections.scm",
      "external-files": [
        "common/common.js"
      ]
    }
```

For this reason, I would be hesitant to try and do something like changing our `language` name in nixpkgs from `markdown_inline` to something like `markdown-inline`.

The fact that Emacs expects the name `libtree-sitter-markdown-inline.so` with a hyphen instead of an underscore makes me suspect that Emacs users commonly install this grammar with a hyphen in its name, though I have evidence of this.

With all this in mind, do you currently prefer that we

a. go with something like the current PR or
b. ask Emacs upstream to invoke `treesit-parser-create` with the underscored name instead?
