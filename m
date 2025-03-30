From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sun, 30 Mar 2025 11:25:42 +0000
Message-ID: <391950.c2764512252@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2764512252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I wonder is whether we should

> Still running, but the second one was pg_checksums.
> 
> All known cases where this would break reverse dependencies are fix (including an additional fix that I broke at some point earlier, when doing the pg_config stuff).

Did not find any other regressions for this PR, but one more for the `pg_config`, here `python3Packages.asyncpg`. I guess when testing this, I didn't expect anything to need pg_config during the checkPhase, so I skipped over asyncpg.. fixed now.

I also tested basic compilation of PG17 on all 4 major platforms, no problems found.
