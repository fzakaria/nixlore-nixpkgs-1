From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovide: add missing cctools.libtool dependency
Date: Sun, 17 Nov 2024 21:43:00 +0000
Message-ID: <354914.c2481607276@nixpkgs.nixlore.dev>
In-Reply-To: <354914@nixpkgs.nixlore.dev>
References: <354914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354914#issuecomment-2481607276
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is very slow these days, and for Darwin it’s basically unusable, so I’m used to manually testing builds for Darwin‐related PRs rather than waiting for it – but of course that meant that Linux didn’t get checked, which is my fault. (Hopefully [whatever form the ofborg redesign takes](https://discourse.nixos.org/t/infrastructure-announcement-the-future-of-ofborg-your-help-needed/56025) will help address these issues so that we can rely on ofborg results for all platforms.)

Since this was on the `staging-next` branch where we buffer up fixes for changes that cause mass rebuilds and monitor the results, there is a natural buffer between any commit being merged and it hitting the `master` branch, and we tend to move on fixes for regressions more quickly. This PR followed the common pattern of fixes for the new Darwin scheme; I’ve reviewed and merged a bunch of these as we work to fix the regressions before the release, and didn’t give this one any more thought than others. However, in this case the new regression being introduced slipped through the cracks and `staging-next` was merged into `master` a few days later.

All of that is on me and not an excuse for my sloppiness here, and I’m sorry that the issue hit the channels. The channel should bump with the fix in the next couple days.
