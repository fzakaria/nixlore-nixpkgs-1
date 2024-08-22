From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Thu, 22 Aug 2024 04:25:15 +0000
Message-ID: <332580.c2303661217@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2303661217
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the PR does the right thing (except for the nu grammar where files are put in the wrong folder as a report mentioend it), probably @humemm is installing a wrong version of the grammar and/or mismatched with nvim-treesitter ? We would need more details. Nix just puts files where neovim expects them, see `:h treesitter`.

@teto, your assumption seems broad. Have you attempted to reproduce the bug? Are there automated tests in nixpkgs that cover edge cases for grammar/query locations? It appears multiple grammars/queries were affected as evident by the discussion here and on the linked issue. I'm new here and not fully familiar with how nixpkgs handles package releases and testing. If there’s documentation or a spec, I’d appreciate a pointer. Simply referring to `:h tree-sitter` isn’t very helpful.

Here are the PR changes. Bespoke bash script that moves queries from one directory to another:

[Link to script](https://github.com/NixOS/nixpkgs/pull/321550/files#diff-7bcde5ff83173c3032fdbc3addc7386ee1b86c5d6ce90bb33b0e54a853d6af70R227)

```bash
# from PR change
echo "moving queries from neovim queries dir"
...
# again 
echo "moving queries from standard queries dir"
```

The PR lacks unit tests that might clarify expectations. Clearly from the comments being echoed what was done is in no way standard. Any guidance on the issue being addressed here would be appreciated.

For context my grammars were installed using `pkgs.vimPlugins.nvim-treesitter.withAllGrammars` and `pkgs.vimPlugins.nvim-treesitter.withPlugins` the errors persist in both cases.

EDIT: removing the queries in `postBuild = "rm -r $out/queries"` solves the issue which leads me to believe that the cp job is creating duplicates as mentioned in the conversation above or the linked issue.
