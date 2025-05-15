From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 07:00:13 +0000
Message-ID: <406825.r2842398039@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#pullrequestreview-2842398039
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of the last commit:
>
>    [Eval](https://github.com/winterqt/nixpkgs/actions/runs/15030866013) took 5m30s
>    [Release checks](https://github.com/winterqt/nixpkgs/actions/runs/15030866009) took 6m50s (a good portion of that time spent waiting for eval to finish)
>
> I think we're in a pretty good spot now that both evals run in parallel.

Yes, we are in the right ballpark here, that's great!

We can probably still improve a bit, but we don't need to do that in here, yet. For example, we could probably reduce the waiting, if we don't wait for the whole eval workflow to finish (which includes process and tag), but only up to the point where the intermediate results are available. This should then make release checks not exceed main eval, hopefully.

But as I said, not a blocker, I'll look into that part for main eval anyway at some point.
