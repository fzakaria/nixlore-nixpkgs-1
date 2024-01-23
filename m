From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Tue, 23 Jan 2024 00:11:47 +0000
Message-ID: <264661.c1905059848@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1905059848
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm snipping because I don't have time to engage on all points here, and I will focus on the interesting part.

> > adding an option like package looks trivial, but we had many instances of subtle issues because the way to construct the final package requires final tweaks and touchups inside the NixOS module and passing naively a naked package can destroy that final processing phase
> 
> > I strongly disagree with the fact this is not the reviewers' duty to ping related people for every PR regarding a NixOS module, except if such people declined to be pinged.
> 
> I still think it is fine for **trivial** module PRs to be reviewed and merged without noticing its maintainers. You fail to change my opinion because your argument about "tweaks and touchups" does not make sense to me.
> 
> I do not understand what those issues are and why this PR causes them. Could you elaborate that? After this PR is applied, if the value of the `package` option is default, isn't this module is equivalent to the old one? And if they are equivalent, all those "tweaks and touchups" you mention do not matter.
> 
> I will probably change my opinion if you help me understand your argument about "tweaks and touchups" more.

Here's an example of a non-trivial module with non-trivial package options which require tweaks and touchups because you need to select the right kernel variant accordingly: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/tasks/filesystems/zfs.nix#L213-L225.

There's many more such packages where there are tweaks and touchups applied to some package, to create a PHP environment, to create a Python environment, to create a software with plugins, etc.

Creating a package option may seem trivial, but this is dependent on the people who know about it to say whether this will not create issues, otherwise, you are just pushing the churn on the maintainer who will have to pick the pieces.

To be clear, this mention **do** matter because I do not know if you literally merged this without any message or nothing to explain for the maintainer what did you look into. This is explicitly in the CONTRIBUTING guide.

FYI, this is the first time in my years of contributing to nixpkgs that I have to debate over this, I am surprised that we don't share this common understanding, and you are saying that there are potentially other people not sharing it. I guess, either I don't see it because I usually work on areas which obviously require maintainer expertise or there's a change in culture. In either case, I could propose a change to CONTRIBUTING in that sense. But the concept of a maintainer is to maintain something and to be pinged when there's a relevant change on something.

I did the PR to CI a long time ago to support this: https://github.com/NixOS/ofborg/pull/641 — I cannot shoulder the whole CI mechanism to make it pass, unfortunately.

Feel free to reach out to me over private if you prefer to finish this discussion in private, different handles are available in my maintainer entry.
