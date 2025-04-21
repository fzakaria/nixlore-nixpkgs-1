From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 19:02:13 +0000
Message-ID: <400565.c2819273550@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819273550
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure about this. The idea is to move them to the aliases file and add a warning, which would mean that leaving them – or adding them back here – will just break the channel. I split the work into multiple PRs, but it’s all done locally; if it was all already merged, then this would rather be something the next person to run `cabal2nix` would have to deal with. I don’t think it makes sense to block a treewide clean‐up of stuff that’s been deprecated for six months on having to get a `cabal2nix` fix in and the `haskell-updates`branch merged.

That said, I’m happy to help the Haskell maintainers resolve any conflicts that result, and look into sending PRs to `cabal2nix` to prevent the problem reoccurring – there are some other unfortunate things that should be fixed, like it using the `freeglut` package instead of `libglut`. Honestly though I am not sure why the overrides are split between `cabal2nix` and Nixpkgs; it’s quite annoying to deal with.
