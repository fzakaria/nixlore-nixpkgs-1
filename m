From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Sat, 21 Jun 2025 11:48:19 +0000
Message-ID: <418504.c2993539953@nixpkgs.nixlore.dev>
In-Reply-To: <418504@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#issuecomment-2993539953
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First bottleneck test. Starting with this:

```
     "core": {
      "limit": 5000,
      "used": 837,
      "remaining": 4163,
      "reset": 1750507929
    },
```

30 minutes into the hourly reset and we only have 837 API calls used. A great time to test.

Triggered the job manually going back 4 hours, hoping to endup at somewhere around 700-800 API calls.

After 1m 45s:

```
update
Processed 112 PRs, made 561 API requests and downloaded 105 artifacts.
```

Hmm... the artifact download requests don't count against the internal reservoir, so the actual API requests made by bottleneck were 456. Dang, missed the limit.

Edit:

The next scheduled run a few minutes later shows this:

```
    "core": {
      "limit": 5000,
      "used": 1534,
      "remaining": 3466,
      "reset": 1750507929
    },
```

I guess we must take the artifacts into account when planning the reservoir limit. They won't count against it, but a run maxing out the reservoir will produce *more* than those requests.
