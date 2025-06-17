From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 17 Jun 2025 06:58:19 +0000
Message-ID: <407434.c2979167434@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2979167434
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hsjobeki Generally we prefer to ask contributors to squash commits as appropriate before merging, since we [prefer to use merge commits for PRs over squashes and rebases](https://github.com/NixOS/nixpkgs/blob/0f843fffeb9f19450ea94fd023a697071c8fd39b/CONTRIBUTING.md#writing-good-commit-messages). In this case, the PR wouldn’t be suitable as a single commit, so it must not be squash merged and the usual thing is to ask the contributor to fix up the history. 

Noted.

>  * Deno's internal logic for managing packages and their cache is not officially documented and not meant to be used as a stable api. So file formats and directory structures that this solution assumes 
> If this is just about the implementation and the FODs themselves should be easy to keep reproducible (i.e., containing only the minimum externally‐fetched data in the simplest format possible, with any complex logic that might change handled in non‐FOD builders) then no worries! I couldn’t tell from skimming the diff.


Regarding the FOD hashes. There is of course the risk of breaking FODs if deno changes its dependency fetching and storing behavior in a breaking manner. if whe where to implement a custom fetcher that wouldnt really reduce the risk by much and cost a lot of effort. This implementation used denos native fetching, letting deno produce its desired output by deno itself. 
We clean up that data as much as possible to reduce the potential breaking surface and influence of impurities. I hope this mechanism will proove itself as stable. Any objections to this approach?
