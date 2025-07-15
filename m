From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Tue, 15 Jul 2025 21:06:46 +0000
Message-ID: <425335.c3075665708@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3075665708
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue title is misleading. The issue is that `py-tree-sitter` only just now has gotten a release for tree-sitter 0.15, so the ecosystem, including textual, hasn't caught up yet. That `staging-next fixes` commit (by me) explicitly marks textual as broken because of that. No need to bisect here I think.

All that needs to happen is that textual does a small adjustment to 1-2 lines of their code due to a breaking change in the `py-tree-sitter` API, and then everything _should_ be fine.

That test failure you are getting for `python3Packages.tree-sitter` is indeed only before I bumped it in https://github.com/NixOS/nixpkgs/commit/2e433f173c7bfe7ff02b01ad355c7eedb8621eda. See the [comment about that](https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3056281422) and [my subsequent PR](https://github.com/NixOS/nixpkgs/pull/424008).
