From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] [Backport release-24.05] Update open-webui to 0.3.12
Date: Sun, 20 Oct 2024 05:40:28 +0000
Message-ID: <332915.c2424612729@nixpkgs.nixlore.dev>
In-Reply-To: <332915@nixpkgs.nixlore.dev>
References: <332915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332915#issuecomment-2424612729
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the heck was this merged? At least half Some of those commits are unsuitable for backporting.
> EDIT: They only looked bad and it took a while to figure out that they are probably fine.
>
> After a careful analysis with the help of @Artturin and @emilazy all backports but the one to open-webui seem to be allowed under the backport guidelines. We weren't able to judge the open-webui bump. In the future please provide a rationale for why such backports are acceptable. Nixpkgs-review not showing any failures is not sufficient. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases.

I did go through the guidelines. The only unacceptable commit seemed to be `duckduckgo-search` and when I went through the changelog, the only breaking change was the change in a dependency but I didn’t see anything about breaking API’s. 

The bumps to packages other than `open-webui` are in the same PR and not separated into their individual PR’s because most of these commits to `master` were also merged alongside `open-webui` bump. 
Edit: or the compilation of `0.3.12` version of `open-webui` required cherry-picking of some commits explicitly (for example, `duckduckgo-search`)

I apologise, I should have mentioned all of this in the PR description to avoid wasting all of your time. I will keep that in mind from next time.
