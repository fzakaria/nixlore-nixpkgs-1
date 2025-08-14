From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: 2.11 -> 2.15
Date: Thu, 14 Aug 2025 16:19:15 +0000
Message-ID: <391309.c3189050519@nixpkgs.nixlore.dev>
In-Reply-To: <391309@nixpkgs.nixlore.dev>
References: <391309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391309#issuecomment-3189050519
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest you look into why r-ryantm didn't open PRs for nvme-cli. Fixing that, would allow you to maintain these on your own.

The error log is here: https://r.ryantm.com/log/nvme-cli/2025-08-13.log

It reads:

```
Dependency [1mlibnvme[0m found: [1;31mNO[0m. Found [36m1.11.1[0m but need: [1m'>=1.15'[0m
```

So I guess you just need to merge the `libnvme` PR first, and then the auto-update for nvme-cli should work again?

You could also look into an update script that updates both together or so.
