From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Fri, 02 Aug 2024 23:08:14 +0000
Message-ID: <300722.c2266244125@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-2266244125
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, evaluation is independent from realization (build) as long as "import from derivation" (IFD) is not used.

Indeed. I guess I was just blabbering something without giving it any actually thought.

Looking back, `sort` and `filter` do introduce an extra synchronization point when computing e.g. `outPath`, but this is mostly irrelevant.

However, I still don't like the idea of sorting by hashes (squinting an eye, this should be equivalent to a random shuffle, when perturbing any inputs). I'd rather sort by names first and then by hashes, just to have stable layouts.
