From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: don't evaluate packages marked as broken
Date: Fri, 23 May 2025 10:11:00 +0000
Message-ID: <409867.c2903951360@nixpkgs.nixlore.dev>
In-Reply-To: <409867@nixpkgs.nixlore.dev>
References: <409867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409867#issuecomment-2903951360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just wondering if there were some errors we would have caught previously, that could now be introduced.

Yes, there are some, theoretically: That's when you try to build a broken package with `NIXPKGS_ALLOW_BROKEN=1`. There could be an eval error for that case, which I think we caught before this PR, but don't do so anymore.

This is a trade-off, and I think doing it the way this PR does it is better: Having an after-eval-broken-eval failure for a package, won't cause trouble with hydra or anything. But skipping rebuilds with nixpkgs-review for packages which have their `broken` attribute removed is really annoying.
