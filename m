From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add force-build-new-FODs.sh maintainer script
Date: Wed, 19 Jun 2024 20:28:32 +0000
Message-ID: <313248.c2179419906@nixpkgs.nixlore.dev>
In-Reply-To: <313248@nixpkgs.nixlore.dev>
References: <313248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313248#issuecomment-2179419906
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:grin: 

It takes just about as long as you suspect, which is why I was interested in piggy-backing on ofborg - it already does the required evals.

There's actually no limit to how long it can take when e.g. a common fetcher's hash changes - it can technically want to build quite a few non-FOD derivations in order to be able to build the FOD derivations. But ofborg itself isn't immune to this sort of thing and usually people ignore crazy ofborg results for staging PRs and the like.

It occurred to me the other day that this script would still have some value if it were simply run periodically against master. Might not catch things pre-merge, but it's better than the current situation.
