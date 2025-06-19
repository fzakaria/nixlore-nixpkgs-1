From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 09:39:05 +0000
Message-ID: <417957.c2987432571@nixpkgs.nixlore.dev>
In-Reply-To: <417957@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#issuecomment-2987432571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we need to wait and if yes, how long, before enabling the checks. Every PR that ran its CI the last time before the merge of this PR, will be blocked from merging until CI is triggered again.

Another way of dealing with that could be to run a one-time CI job that goes back a certain amount of time and manually creates a status check with the same name for all PRs which had passed all jobs. We'd probably want to limit this, because after a certain time X, a PR can be very well considered out of date and CI should run again. But this would allow for a smoother transition.
