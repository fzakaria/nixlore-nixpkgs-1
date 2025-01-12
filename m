From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-01-11
Date: Sun, 12 Jan 2025 11:13:34 +0000
Message-ID: <373041.c2585690543@nixpkgs.nixlore.dev>
In-Reply-To: <373041@nixpkgs.nixlore.dev>
References: <373041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373041#issuecomment-2585690543
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a couple of questions that I'd be grateful if anyone can clarify:
> 
>     1. The note above the package versions says:
> 
> 
> > When updating these, please also take a look at the changes done to kernel config in the xanmod version commit
> 
> But which changes should we look for, exactly? Is it just the ones in `structuredExtraConfig`?

Here is meant to check in the xanmod tree, if there have been any changes to the kernel config that we want/need to copy over to our `structuredExtraConfig`, so that we are kinda similar on the important configs of xanmod (there are atm still quite some diffs between upstream xanmod config and ours) due to different defaults on some non-xanmod patch specific settings

>     2. I've noticed that the number of rebuilds for xanmod is always big (`501-1000`), but we're merging to master instead of staging. I assume this is fine, but I'm wondering about the reason. Is it because the rebuilt packages are just kernel modules?

Yes, AFAIK it will have to rebuild all modules for the kernel, as they are in scope of the kernel package.
