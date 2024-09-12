From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_topiary:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 12 Sep 2024 16:46:27 +0000
Message-ID: <340964.c2346783472@nixpkgs.nixlore.dev>
In-Reply-To: <340964@nixpkgs.nixlore.dev>
References: <340964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340964#issuecomment-2346783472
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this is even documented [in `fetchgit`'s source]:
> fetchgit has one problem: git fetch only works for refs.
> This is because fetching arbitrary (maybe dangling) commits creates garbage collection risks and checking whether a commit belongs to a ref is expensive. This may change in the future when some caching is added to git (?)
> Usually refs are either tags (refs/tags/*) or branches (refs/heads/*)
> Cloning branches will make the hash check fail when there is an update.
> But not all patches we want can be accessed by tags.
>
> The workaround is getting the last n commits so that it's likely that they still contain the hash we want.
>
> for now : increase depth iteratively (TODO)

TODO indeed  :joy_cat: 

[in `fetchgit`'s source]: https://github.com/NixOS/nixpkgs/blob/9908000d505c5ef87bfc4940e7b2e62154a74dd8/pkgs/build-support/fetchgit/default.nix#L34-L54

PS: now reading `fetchgit/builder.sh` and regretting my life choices  :crying_cat_face:
