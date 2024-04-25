From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: move tooling that's used within nixos and nixpkgs in-tree
Date: Thu, 25 Apr 2024 16:06:31 +0000
Message-ID: <306721.c2077653892@nixpkgs.nixlore.dev>
In-Reply-To: <306721@nixpkgs.nixlore.dev>
References: <306721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306721#issuecomment-2077653892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I am worried about is that one needs to compromise on CI.

That's not even the biggest problem with CI. If it is out of tree, you can just add new CI checks without much consideration and if it breaks things, it's just an out of tree repo, not that painful. If it would be in tree, every CI change would need to be carefully reviewed to not impact any other files. Scalability is already a big concern and would then be a major factor in choosing CI actions.

Also some tools can only be configured by placing config files in the root of the repository. This would easily clutter the repository.

Also we will easily find projects which want conflicting settings which are then no longer possible.

Triggering ofborg for every push of every project is very expensive and just wasteful.

Configuring CI actions could also become more challenging if we need to carefully configure everything to not work tree wide.

Installing rust crates from git would also no longer be a viable option of cloning the repo can take multiple minutes.

> I myself have PRs open in both of these repos for months that basically got ignored, and it's not like we can request someone else to review because there is only one person to review.

Then the root problem is that there are to little maintainers and we need to introduce more together with the original maintainers.

> How does changing the repo owner solve the issues raised?

That we have more power in nix-community to add new maintainers in case the original are totally absent. It basically prevents a hard fork.

Also new maintainers can be added with just a few clicks without them having to accept invites to new orgs. 

> The main goal of moving this in-tree would be to raise the number of people that can merge from 1 to 200-something.

Will that solve the problem? I doubt it. It would at the same time diffuse responsibility between many people and it wouldn't increase the amount of people with good knowledge about the code and that feel responsible to keep the tool in good working condition.

> And in-tree PRs get more opportunity for feedback from nixpkgs contributors (since these projects have an impact on nixpkgs).

For very deeply coupled projects this is correct but most tools you listed are just loosely coupled and work as well with our of tree projects.
