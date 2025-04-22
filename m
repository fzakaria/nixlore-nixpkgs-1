From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:56:28 +0000
Message-ID: <400934.rc2054946123@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054867150@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054867150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054946123
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>  ## Commit conventions
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- A commit should _only_ be split into more commits if it's not independent and understandable by itself.

> * Commits should "stand alone". We should be able to merge the first N commits of your PR without breaking nixpkgs.

While I think this is a very valuable principle in general, it’s difficult to consistently uphold in Nixpkgs. For instance, major updates to core libraries often require dozens to hundreds of downstream packages to be adapted for them. Sometimes those commits are in the same PR and sometimes they’re spread out over several in the course of a `staging-next` cycle, but squashing them all into a single commit is rarely practical and usually makes review worse. (For this reason, you usually want to bisect Nixpkgs with `--first-parent` when you can, and bisecting `staging` is… interesting.)
