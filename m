From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 19:18:27 +0000
Message-ID: <418496.rc2159548105@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159548105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -63,7 +66,7 @@ jobs:
>        - name: Build NixOS manual
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
> -          (github.base_ref == 'master' || startsWith(github.base_ref, 'release-'))
> +          !contains(inputs.baseType, 'staging')

When I initially read this, I thought it was looking for a "staging" substring infixed in the base branch name.

That's clearly not the case, but I wonder if my initial confusion demonstrates the need to mention the new concept of a "branch type" in the workflows README?
