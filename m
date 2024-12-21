From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 21 Dec 2024 15:56:24 +0000
Message-ID: <303849.c2558158697@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558158697
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So yes, the tests add some more in chunk 8. But almost every chunk has much more already without tests.

I fixed the big regression across every chunk. It was caused by making pkgsi686Linux a cross compilation more often than necessary. After going back to the original behavior in that regard, the memory usage dropped considerably.

We can still see an additional 12 GB used in chunk 8, which is related to the new top-level tests. This is the number I had locally, CI seems to only take ~15 GB instead of 18 GB for this chunk - and with a bit of luck the eval of both linux systems succeeded, since this chunk was run last. But we ended up with:

```
Available memory: 253 MiB, free swap: 1 MiB
```

So this is not really sustainable.

My only idea here is to make this an optional test-suite to be run manually. The code itself should avoid most regressions in that area, when modifying package sets, so that should be fine.
