From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Tue, 15 Jul 2025 23:09:01 +0000
Message-ID: <425335.c3076013320@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3076013320
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That issue title is misleading. The issue is that `py-tree-sitter` only just now has gotten a release for tree-sitter 0.15, so the ecosystem, including textual, hasn't caught up yet. That `staging-next fixes` commit (by me) explicitly marks textual as broken because of that. No need to bisect here I think.
> 
> All that needs to happen is that textual does a small adjustment to 1-2 lines of their code due to a breaking change in the `py-tree-sitter` API, and then everything _should_ be fine.
> 
> That test failure you are getting for `python3Packages.tree-sitter` is indeed only before I bumped it in [2e433f1](https://github.com/NixOS/nixpkgs/commit/2e433f173c7bfe7ff02b01ad355c7eedb8621eda). See the [comment about that](https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3056281422) and [my subsequent PR](https://github.com/NixOS/nixpkgs/pull/424008).

Thanks, that clears some things :)

What about the first occurrence of `Incompatible Language version 15. Must be between 13 and 14`? You talked about how it was fixed but what caused it? Probably rolling it back would break more packages, so this is mostly for curiosity

If the API breakage can be fixed by just 1-2 lines, we can add a patch for it. I'll be able to work on this in ~10 hours, anyone feel free to do it earlier

Our other option is downgrading all the languages (`python3Packages.tree-sitter-{rust,html,javascript,json,...}`), but it's too much work and it will be reverted anyway, so I'm going with the textual patch. Reverting https://github.com/NixOS/nixpkgs/commit/2e433f173c7bfe7ff02b01ad355c7eedb8621eda and temporarily disabling tests that are failing due to the too new tree-sitter languages makes textual build again

I changed my mind, I don't know enough tree-sitter to implement a patch (we'd need a `QueryCursor` instead of a `Query`), and turns out only `tree-sitter-rust` needs to be reverted next to py-tree-sitter
