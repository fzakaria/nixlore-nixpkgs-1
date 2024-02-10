From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.11] python3Packages.gevent: Cherry-pick fixes to events.py for Python < 3.10
Date: Sat, 10 Feb 2024 07:51:54 +0000
Message-ID: <287553.c1936920553@nixpkgs.nixlore.dev>
In-Reply-To: <287553@nixpkgs.nixlore.dev>
References: <287553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287553#issuecomment-1936920553
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bjornfor!

> Since this is a mass rebuild I think you should mark the PR as draft, re-target the branch to staging-23.11 and un-draft.

At first it was a mass rebuild, then I added a `lib.optionals (pythonOlder "3.10")` guard and now it needs a rebuild of just 5 derivations (easyabc, friture, google-compute-engine, ntfy, transifex-client).

These patches are no-op on Python ≥ 3.10, so there is no need to rebuild more than needed.

> Also, we prefer "git cherry-pick -x COMMIT_FROM_MASTER" over manually cherry picking. Can you try that?

I meant that I cherry-picked from upstream, not from nixpkgs master. Sorry if I used wrong terminology. In nixpkgs master we have gevent 23.9.1 which does not need these patches (they are included in ≥ 23.7.0).
