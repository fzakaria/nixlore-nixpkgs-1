From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Wed, 07 Aug 2024 08:45:46 +0000
Message-ID: <332747.c2272947772@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#issuecomment-2272947772
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, note that `tree-sitter_0_21` will be propagated when a certain package adds `textual.optional-dependencies.syntax` to its dependencies.

Yea indeed it is a weird thing to do.

> Did you notice that `grep-ast` depends on `tree-sitter_0_21` through `tree-sitter-languages` in #331173 ?

No.. (perhaps I should have added my self to the maintainers.)

> So the current `tree-sitter-languages` and `lsp-tree-sitter` are unacceptable.

OK, that is convincing.

> I found that `textual` does not require `tree-sitter-languages` for testing and removed it from nativeCheckInputs.

That's good. I took the liberty to rebase the PR onto latest `master`, so it is a bit more clear what is the state of things before and after and changed a bit the commit order, and the `textual` commit's message.
