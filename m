From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update hackage and stackage
Date: Mon, 21 Oct 2024 20:13:18 +0000
Message-ID: <346720.c2427628892@nixpkgs.nixlore.dev>
In-Reply-To: <346720@nixpkgs.nixlore.dev>
References: <346720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346720#issuecomment-2427628892
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've merged the current iteration into `staging-next`, so it will only propagate to `master` after #348827 is merged. This has been done in an effort to reduce the impact on `master` since we haven't been able to build/test any packages on Darwin (due to a lack of darwin build capacity). Merging to master would have meant introducing ~16k darwin rebuilds without any  binary cache behind them.

Additional fixes can go to `staging-next` now. I won't open a new iteration for a bit since it would also need to target `staging-next` initially (which probably means extra delay until our jobset chews through the new builds) and there's no real incentive yet. We are waiting for a release of `ghc-lib-parser` and friends so we can have HLS for 9.8.3.
