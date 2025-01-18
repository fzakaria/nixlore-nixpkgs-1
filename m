From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: merge merge-base into haskell-updates
Date: Sat, 18 Jan 2025 12:32:07 +0000
Message-ID: <367709.c2599698246@nixpkgs.nixlore.dev>
In-Reply-To: <367709@nixpkgs.nixlore.dev>
References: <367709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367709#issuecomment-2599698246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference between the two situations I've outlined above I could think of is that the merge commit merging haskell-updates into master would be part of the branch going forward (or at least as soon as master would be merged into haskell-updates again). With the current situation this only happens after the merge commit goes from staging to staging-next to master and via the merge workflows to staging-next and then to staging, so it is part of the merge-base of haskell-updates and staging.

This definitely causes that the branch always shows up as conflicting with staging since staging is always ahead by the merge conflict that also touches all the files haskell-updates does. This is not a problem in practice, you just have to merge manually and git will be able to solve all “conflicts” automatically.

It seems like the likeliest explanation for the UI glitch on GitHub, but I'm also not quite sure. That you can get the UI out of this bad state shows that it doesn't *have* to be this way. It is hard to know what GitHub caches internally to cause this problem…
