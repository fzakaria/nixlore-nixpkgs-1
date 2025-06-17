From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 14:01:25 +0000
Message-ID: <417512.c2980507216@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980507216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First run after merge here: https://github.com/NixOS/nixpkgs/actions/runs/15709322963

Key facts:

```
    "core": {
      "limit": 5000,
      "used": 652,
      "remaining": 4348,
      "reset": 1750171514
    },
```

> Notice: Processed 40 PRs, made 133 API requests and downloaded 30 artifacts.

Note: This was a run for PR updates from **1 hour**, not since the last scheduled run.

The unix timestamp is `Tue Jun 17 2025 14:45:14 GMT+0000`. So roughly 15 minutes in, and we have made 650 requests over all jobs.

Seems like we make quite some more API requests elsewhere, too.

Edit: As a conclusion, it's clear why we hit the limits with a run of 24h, which would be more than 2,5k requests. This won't fit with all the other requests needed. But probably more requests are made in other jobs compared to this one on regular schedule.
