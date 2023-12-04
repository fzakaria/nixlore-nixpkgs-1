From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-01
Date: Mon, 04 Dec 2023 21:23:35 +0000
Message-ID: <271377.c1839500277@nixpkgs.nixlore.dev>
In-Reply-To: <271377@nixpkgs.nixlore.dev>
References: <271377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271377#issuecomment-1839500277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think I am ready with

- https://github.com/NixOS/nixpkgs/pull/268097

I would really like to merge it fairly soon, since right now I'm able to compare it against `release-23.11`.  If a job builds on `release-23.11` (in theory every job should) and also builds on the `gcc13` PR, but breaks when that PR is rebased to `staging`, then the culprit is in the ~week worth of commits between branchoff and current `staging`.

The longer I wait, the larger the divergence gets, and the harder it will be to figure out whether a failing job is due to `gcc13` or due to something that happened post-release.

Do you have any objections to me landing the `gcc13` version-bump soon?  Currently out of 51,255 jobs there are less than 412 failing jobs.  Most are leaf jobs (no referrers), so I've picked all the low-hanging fruit... at this point it's getting to the point of "one fix = one build succeeds".
