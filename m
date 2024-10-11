From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix codeowner workflow for branches starting with "pr"
Date: Fri, 11 Oct 2024 22:10:08 +0000
Message-ID: <347831.rc1797461125@nixpkgs.nixlore.dev>
In-Reply-To: <347831.rc1797419853@nixpkgs.nixlore.dev>
References: <347831@nixpkgs.nixlore.dev> <347831.rc1797419853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347831#discussion_r1797461125
X-GitHub-Login: philiptaron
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

Race conditions are the worst! I'd be glad to merge the change you suggest, @jian-lin, with a little test like what Silvan has illustrated in the PR headmatter above.
