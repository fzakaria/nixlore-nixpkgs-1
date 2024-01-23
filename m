From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Tue, 23 Jan 2024 01:21:38 +0000
Message-ID: <264661.c1905122291@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1905122291
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have time to engage on all points here

Thanks for your time.

> Here's an example of a non-trivial module with non-trivial package options which require tweaks and touchups because you need to select the right kernel variant accordingly: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/tasks/filesystems/zfs.nix#L213-L225.

> There's many more such packages where there are tweaks and touchups applied to some package, to create a PHP environment, to create a Python environment, to create a software with plugins, etc.

> Creating a package option may seem trivial, but this is dependent on the people who know about it to say whether this will not create issues, otherwise, you are just pushing the churn on the maintainer who will have to pick the pieces.

I thought you were talking about this specific change to this specific module.  Does those above apply to this specific change?  I do not think so.

To be clear, I merge this without pinging related people because I am sure this PR is equivalent (definition can be found [here][eq-def]) and does not cause breakages.


> To be clear, this mention do matter because I do not know if you literally merged this without any message or nothing to explain for the maintainer what did you look into.

When reviewing this PR on 2023-11-01 (the same day as h7x4 did his review), I think I have done it right.
1. I checked the whole module to ensure that this change is equivalent (definition can be found [here][eq-def]).
2. I also noticed the format of commit message and PR title is wrong, so I changed the PR title.  I did not comment about commit message format because h7x4 already did that.
3. I noticed that `mkPackageOptionMD` should be used but I did not comment because h7x4 already did that.
4. I added the backport label because this PR was valid to be backported and backporting is requested by the author.
5. I subscribed to this PR so that this PR can be merged in time after requested changes were made.

I will state what I have reviewed clearly in the future.  Thanks for pointing out that.

> This is explicitly in the CONTRIBUTING guide.

Thanks for the pointer.  I have read that guide but forgotten this one:

> Ensure that the module maintainers are notified.

Since pinging maintainers are written in the doc, I will do that for trivial PRs as well in the future.  Sorry for not notifying you in this PR.

BTW, I suggest adding yourself to the `maintainers` of this module.

> But the concept of a maintainer is to maintain something and to be pinged when there's a relevant change on something

I agree.  As I said above, I seldom ping related people for trivial PRs nowadays to save my time because some (or many?) maintainers are just not responsive.

> I did the PR to CI a long time ago to support this: https://github.com/NixOS/ofborg/pull/641 — I cannot shoulder the whole CI mechanism to make it pass, unfortunately.

Good to know that there is a PR for this.  I may help in the future.

> Feel free to reach out to me over private if you prefer to finish this discussion in private

Thanks.  However, I prefer openness and transparence.

[eq-def]: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1905047677
