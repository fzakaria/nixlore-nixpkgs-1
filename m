From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sat, 17 May 2025 20:45:21 +0000
Message-ID: <406825.c2888576975@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888576975
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While thinking about this, I had an idea... could we potentially implement a much cheaper purity check?

What if we only checked those attrpaths that end up as a rebuild between the master eval / PR eval for purity? We don't really need to check all those that didn't change!

Yes, for PRs targeting staging which rebuild the world, this will be the same as a full eval. Buf if CI is slower for those (because they need to be chained after the comparison!), but *much faster* for the big majority of cases we're dealing with against master... that should be a net win?
