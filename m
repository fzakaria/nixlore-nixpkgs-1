From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Sat, 21 Jun 2025 12:09:30 +0000
Message-ID: <418504.c2993548576@nixpkgs.nixlore.dev>
In-Reply-To: <418504@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#issuecomment-2993548576
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second bottleneck test, this time for 8 hours:

We start with:

```json
     "core": {
      "limit": 5000,
      "used": 1776,
      "remaining": 3224,
      "reset": 1750507929
    },
```

With ~14 minutes to go and more than 3k requests free, I figured I could run another time here.

The run is now waiting to get more requests: https://github.com/NixOS/nixpkgs/actions/runs/15795459920/job/44526901487

This means, it will now need... an hour before it completes :)

Seems to work.

With d00d3190d6ae913d32bbb2d8133da5558a5cbe07, we would want to go back until the merge of the PR workflow to fix those PRs. That's ~73 hours right now. If we need the same number of API requests as right now, that would come out at... 16-17 hours including the waiting time. That will be too much for the 6 hours the GitHub has.

To sensibly work with manual triggers, we probably need one of:
- The ability to specify a time range on which to operate. From/to.
- Run the PR list "from the end", i.e. from older to newer. Then one run could do as much work as it can - and we know the cutoff point at the end, where we start the next job.

Of course, there's one thing that could speed the whole labeling up big time: Running this with a separate token. If that was a token only used for this use-case, then we could get up to 5k requests / hour.
