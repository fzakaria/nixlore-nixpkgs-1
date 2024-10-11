From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix codeowner workflow for branches starting with "pr"
Date: Fri, 11 Oct 2024 21:00:51 +0000
Message-ID: <347831.rc1797419853@nixpkgs.nixlore.dev>
In-Reply-To: <347831.patch.299a18147732@nixpkgs.nixlore.dev>
References: <347831@nixpkgs.nixlore.dev> <347831.patch.299a18147732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347831#discussion_r1797419853
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -60,10 +60,9 @@ git -C "$tmp/nixpkgs.git" remote add fork https://github.com/"$prRepo".git
> [...]
>  
> -# This should not conflict with any refs in Nixpkgs
> -headRef=refs/remotes/fork/pr
> -# Only fetch into a remote ref, because the local ref namespace is used by Nixpkgs, don't want any conflicts
> -git -C "$tmp/nixpkgs.git" fetch --no-tags fork "$prBranch":"$headRef"
> +# Our local branches mirror Nixpkgs, so make sure to not try to update any to avoid conflicts
> +git -C "$tmp/nixpkgs.git" fetch --no-tags fork "$prBranch"
> +headRef=$(git -C "$tmp/nixpkgs.git" rev-parse HEAD)

IIUC, `headRef` should point to the PR head, which is not the case here.  The following patch should fix it.
```suggestion
headRef=$(git -C "$tmp/nixpkgs.git" rev-parse refs/remotes/fork/"$prBranch")
```

---

BTW, I think there is no conflict to avoid because only refs under "refs/remotes/fork" will be updated.  I am not a git expert so take my words with a grain of salt.
