From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.textual: 2.1.2 -> 3.0.0; python312Packages.tree-sitter-markdown: init at 0.4.1
Date: Fri, 28 Mar 2025 18:47:18 +0000
Message-ID: <393988.c2762167439@nixpkgs.nixlore.dev>
In-Reply-To: <393988@nixpkgs.nixlore.dev>
References: <393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393988#issuecomment-2762167439
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good news is later textual bumps should have less failing tests, as adding the tree-sitter grammars as check inputs fixed many tests

The bad news is it looks like a common element, `TextArea` has a closer integration with tree-sitter, making `python312Packages.textual-textarea`'s and `memray`'s  test fail and I assume it will cause issues when users actually use them (probably even more packages are affected which doesn't have tests).

And since the grammar collection`python312Packages.tree-sitter-languages` is [officially unmaintained](https://github.com/grantjenks/py-tree-sitter-languages?tab=readme-ov-file#status) and has been broken in nixpkgs, reverse dependencies of textual don't get the grammars. However we should be able to replace it with https://github.com/Goldziher/tree-sitter-language-pack
