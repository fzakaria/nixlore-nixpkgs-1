From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 14:39:04 +0000
Message-ID: <356274.c2483243313@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483243313
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try if adding a `neovimUtils.grammarToPlugin` fixes the issue?

```diff
 (
-  pkgs.tree-sitter.buildGrammar {
+  pkgs.neovimUtils.grammarToPlugin (pkgs.tree-sitter.buildGrammar {
     language = "timesheet";
     version = dot-vim.rev;
     src = "${dot-vim}/utils/treesitter-timesheet";
     generate = true;
-   }
+   })
 )
```
