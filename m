From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Wed, 07 Aug 2024 06:39:28 +0000
Message-ID: <332747.c2272731811@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#issuecomment-2272731811
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you notice that `grep-ast` depends on `tree-sitter_0_21` through `tree-sitter-languages` in https://github.com/NixOS/nixpkgs/pull/331173 ?
Also, note that `tree-sitter_0_21` will be propagated when a certain package adds `textual.optional-dependencies.syntax` to its dependencies.

We can't control the downstream packages or the user environment.
So the current `tree-sitter-languages` and `lsp-tree-sitter` are unacceptable.
