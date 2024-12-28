From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:24:42 +0000
Message-ID: <368656.r2524469219@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#pullrequestreview-2524469219
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Personally, just from a glance, the amount of issue templates seem a bit excessive (ten in total) — so much so that it struggles to fit on my screen. The more templates we have, the more users have to *think* before choosing a category which adds a considerable barrier to entry.

The order in which these are laid out are also quite strange. Backport requests, then bug reports, build failures, requests for docs/modules/packages, *tracking* issues (which only existing contributors should make, honestly), and update requests. I suspect the reason is that it's laid out in lexicographic order by default, but that's plainly unintuitive. Based on the frequency of these issue types in my experience, IMO the order should be more:

- Bug report (unify all different categories too ­— we can't expect people to know the difference between a NixOS module bug and a package bug all the time, and Darwin should ideally just be a checkbox)
- Build failure
- Request: *new* package
- Request: package *update* — note: we should tell people that *diverging* forks should count as new packages, while a non-diverging one should be a package update (we should define what does mean, too); they should also check any recent merged PR against `master` as sometimes people make package update requests only to realize that it's in master but not unstable
- Request: new NixOS module
- Request: backport to stable
- Request: documentation
- ~~Tracking issue~~ (remove: contributors should make those manually)

I haven't read each template thoroughly yet, but I think I'll have something to say about that too
