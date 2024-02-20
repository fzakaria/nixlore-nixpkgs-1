From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Tue, 20 Feb 2024 16:57:36 +0000
Message-ID: <289649.c1954645379@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1954645379
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're confusing something here, this failure was not an edge case. The RFC clearly [specifies](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#semantics) that only `pkgs.callPackage` can be used for packages in `pkgs/by-name`. And it also [mentions](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#drawbacks) the drawback that it won't work for alternate `callPackage` functions. This is also [documented](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#limitations) in Nixpkgs (also [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#nix-evaluation-checks)).

This was [caught](https://github.com/NixOS/nixpkgs/actions/runs/7941802836/job/21684499656) in the original PRs CI check, properly causing it to fail. And I could've confirmed that the failure is legitimate if I got a ping beforehand (which I didn't). The PR was merged regardless, probably because of there being false positives [in the past](https://github.com/NixOS/nixpkgs/pull/285089), but these were all fixed already, so this was not the case here. If failing CI is ignored, I expect the one merging it to have made sure that it won't cause problems, which was not done here. I can't take the blame for this.

So really, this is simply a case of the master branch being broken. And just like _all_ other CI checks, the `pkgs/by-name` check also fails for all PRs in such a case, even if those PRs don't have anything to do with the failure. There is nothing special about the `pkgs/by-name` check in that regard. Now because `pkgs/by-name` is one of the few checks that even _has_ access to the base branch, it _can_ give a better error message if the base branch already fails. I even [implemented](https://github.com/NixOS/nixpkgs/pull/257735) this in the past, though it was later [dropped](https://github.com/NixOS/nixpkgs/pull/272395) for other reasons, this could be implemented again though.

The only things I do take the blame for are the past false positives which caused some confusion, but by now these are all fixed, and I actively informed all affected PRs of this. I also take the blame for the confusion regarding error messages and the one unanticipated edge case (totally unrelated to master failing fyi). The CI check should indicate whether merging a PR would break master, and what one can do to make CI succeed. This is already [tracked](https://github.com/NixOS/nixpkgs-check-by-name/issues/6) and I already started working on it this week. It's really tricky to get right though, so please be patient.
