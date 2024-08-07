From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Wed, 07 Aug 2024 05:53:57 +0000
Message-ID: <332747.r2222687876@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#pullrequestreview-2222687876
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good overall, I wonder how come so many packages got dependent on `tree-sitter_0_21`... I'm only a bit confused about the changes to `python31{1,2}Packages.textual`:

The `optional-dependencies.syntax` attribute is confusing to me - why not change there the `tree-sitter` dependency to `tree-sitter_0_21`? If the last commit will be included eventually, the `optional-dependencies.syntax` attribute will almost never be evaluated, but it is still confusing, especially since this PR is meant to avoid mixing different versions of the same python package in the dependency tree of packages.

Another thing that bothers me, is the fact that without the last commit, `python312Packages.textual` builds fine on Hydra. However, `python311Packages.textual` doesn't evaluate because
`tree-sitter-languages` is marked as broken on Darwin. Although the `lib.optionals` condition should not add it to `optional-dependencies.syntax`. Do you know how to explain that please @natsukium ?

Also, if the goal of the last commit is to fix the `python31**1**Packages.textual`, the commit message should indicate that.
