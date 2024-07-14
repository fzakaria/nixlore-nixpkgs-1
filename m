From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter: incorrect pname for some grammars
Date: Sun, 14 Jul 2024 13:00:26 +0000
Message-ID: <324764.c2227340756@nixpkgs.nixlore.dev>
In-Reply-To: <324764@nixpkgs.nixlore.dev>
References: <324764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324764#issuecomment-2227340756
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recap, because we noticed nuance and changed our minds:

## Problem

This is about the pnames of packages in `#tree-sitter.builtGrammars` (they show up in other paths, as well, by the way).

From the implementation code, it would _appear as if_ their pnames should be `<language>-grammar`:

 https://github.com/NixOS/nixpkgs/blob/c9d9fd0c619e2f73f94e4a79abad722e578ff7f1/pkgs/development/tools/parsing/tree-sitter/grammar.nix#L10-L11

https://github.com/NixOS/nixpkgs/blob/c9d9fd0c619e2f73f94e4a79abad722e578ff7f1/pkgs/development/tools/parsing/tree-sitter/grammar.nix#L20

But in reality, only two of them (`#tree-sitter.builtGrammars.tree-sitter-{org-nvim,markdown-inline}`) have these pnames. The rest have `tree-sitter-<language>-grammar`.

And that is because that implementation is called with the value provided as `language` being `"tree-sitter-<language>"` except for the two mentioned above. Here that is:

https://github.com/NixOS/nixpkgs/blob/c9d9fd0c619e2f73f94e4a79abad722e578ff7f1/pkgs/development/tools/parsing/tree-sitter/default.nix#L58

## Suggested "solution A"

Accept the pname format `tree-sitter-<language>-grammar` — which all but two packages have. And refactor the implementation to make that appear intentional. Not as a means of covering up the blooper :sweat_smile:, though.
