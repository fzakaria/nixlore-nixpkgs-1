From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 01:53:42 +0000
Message-ID: <262721.c1774310997@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774310997
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Treewide: script adds strictDeps=false to every file that doesn't have it.

The easiest way to do that should be using the [tree-sitter](https://docs.rs/tree-sitter/latest/tree_sitter/) bindings in rust with [tree-sitter-edit](https://docs.rs/tree-sitter-edit/latest/tree_sitter_edit) (or in typescript if preferred)

There are not many uses of `tree_sitter_edit` sadly https://github.com/search?q=tree_sitter_edit+NOT+is%3Afork+lang%3Arust&type=code

Luckily there are more uses of [tree_sitter::InputEdit](https://docs.rs/tree-sitter/latest/tree_sitter/struct.InputEdit.html#) which should be the hard part

I've done some tree-sitter stuff in [nixpkgs-lint](https://github.com/nix-community/nixpkgs-lint), so some bits(`find_nix_files`) could be copied from it, but I haven't touched ts editing.

> The migration causes massive merge conflicts anyways, which is the main argument against a treewide script that inserts strictDeps=false into every derivation.

If it's scripted then it doesn't really matter much which point a treewide is done.
