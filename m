From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 06:55:03 +0000
Message-ID: <368656.c2564235454@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2564235454
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, just from a glance, the amount of issue templates seem a bit excessive (ten in total) — so much so that it struggles to fit on my screen. The more templates we have, the more users have to _think_ before choosing a category which adds a considerable barrier to entry.
> ...
> Bug report: (unify all different categories too ­— we can't expect people to know the difference between a NixOS module bug and a package bug all the time, and Darwin should ideally just be a checkbox)

Yes, unfortunately the amount of templates (especially from bug report) is due to a GitHub limitation. I can't add the `darwin` label through a checkbox, for instance. I need to make a whole new template for that. The ideal solution to this problem is to get GitHub to somehow implement `if` conditions in YAML to only show users the required information at any given time.

But, consider that it may be a good idea to make users *think* before submitting. We have thousands of open issues. A non-insignificant amount of users do no research into their issues before submitting, making them difficult to resolve. Perhaps the slightly higher bar of entry isn't such a bad thing if it'll net us well-thought-through issues.

> Tracking issue: (remove: contributors should make those manually)

I agree, but the only two templates I've made are the backport one and the extra bug report ones. The tracking issue template was implemented in #316129, so I'll ask my coincidentally-named counterpart, @Sigmanificient, for an approval before deleting it.

> Request: package _update_ — note: we should tell people that _diverging_ forks should count as new packages, while a non-diverging one should be a package update (we should define what does mean, too); they should also check any recent merged PR against `master` as sometimes people make package update requests only to realize that it's in master but not unstable

I'm surprised that's common enough to warrant concern! I'll add a note.

> The order in which these are laid out are also quite strange. Backport requests, then bug reports, build failures, requests for docs/modules/packages, _tracking_ issues (which only existing contributors should make, honestly), and update requests. I suspect the reason is that it's laid out in lexicographic order by default, but that's plainly unintuitive. Based on the frequency of these issue types in my experience, IMO the order should be more:
> 
>     * Bug report 
> 
>     * Build failure
> 
>     * Request: _new_ package
> 
>     * Request: package _update_
> 
>     * Request: new NixOS module
> 
>     * Request: backport to stable
> 
>     * Request: documentation
> 
>     * Tracking issue
> 

Yes, for some reason GitHub orders the issue forms based on their *filenames*. I think this is easily solvable by prefixing them with numbers though.
