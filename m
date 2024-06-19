From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 21:47:43 +0000
Message-ID: <320999.c2179495535@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#issuecomment-2179495535
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did I rebase to the right branch?

![image](https://github.com/NixOS/nixpkgs/assets/5861043/ba38c8f2-82ff-4746-98e3-2d388c1c7c6a)

Something could be off. Or staging/staging-next has been merged. [Likely this.]

To guarantee it is solid. Let's do the following:

I have named `nixpkgs` as `upstream`. If you have it named something else, use that name.

> git fetch upstream staging
> git reset --hard upstream/staging
> git cherry-pick 07c1f4e1e6be98dddf70a77e29becf56b0639612
> git cherry-pick 35b5a13095d8c1ca631afc03df42dbb65dc121bd

Result will be like this: [minus `nixpkgs-staging`, which is a local branch here]

![image](https://github.com/NixOS/nixpkgs/assets/5861043/b218d8b2-22a6-42ad-8a0a-b6b0e7feead7)

If you do this, you'll have a clean staging with your commits for sure.

Then, you have to force push it to the remote branch you have used.
