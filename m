From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Sat, 15 Feb 2025 11:07:56 +0000
Message-ID: <382282.c2660873320@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2660873320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that the client update (#382032) is delayed due to a regression in the release (https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/).

Since the `postgresql` package exposes `psql` and `libpq` as well, I assume that the regression potentially affects this PR as well.

We could probably just try to backport https://github.com/postgres/postgres/commit/a92db3d02dbd77612adc1a0a83d54dfef7dd8345 for a week until the new release is out. We could do the same with `libpq`, but the usefulness depends a bit on the staging-next cycle.

@vcunat can we get #382032 into the current staging-next cycle? In that case we'd try to backpatch the commit above. If not, then we can also wait for the next release next week (which would probably be too late for staging-next).

Also, what about this PR - master, staging, staging-next? What are our options given https://www.postgresql.org/support/security/CVE-2025-1094/ ?
