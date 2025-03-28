From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.textual: 2.1.2 -> 3.0.0; python312Packages.tree-sitter-markdown: init at 0.4.1
Date: Fri, 28 Mar 2025 20:52:51 +0000
Message-ID: <393988.c2762479271@nixpkgs.nixlore.dev>
In-Reply-To: <393988@nixpkgs.nixlore.dev>
References: <393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393988#issuecomment-2762479271
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`harlequin` doesn't work with textual 3.0.0 as it depends on tree-sitter sql grammar, which is not packaged as a python module and it is not trivial to do. Even if we package the sql grammar, who knows what other grammars do all of the other reverse dependencies need. Some ideas that came to my mind to solve it:
1. package https://github.com/grantjenks/py-tree-sitter-languages, a fork of our currently packaged `python312Packages.tree-sitter-languages`: it doesn't have a lockfile for the grammars which we probably need to create and maintain, and has a non-trivial build process
2. somehow reuse the generated nvim-treesitter grammars
3. check reverse dependencies one-by-one, after noticing package X is broken, package the grammars for it
4. patch out this tight tree-sitter integration from textual or make it optional

I won't have a lot of time in the near future due to midterms, feel free to continue this in another PR.
