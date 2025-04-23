From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 17:17:06 +0000
Message-ID: <400934.rc2056544197@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2055743783@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2055743783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2056544197
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> +    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +
> +> [!Note]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.

> **I** would certainly expect a contributor to split things up like this

Well, not to focus on my own PR too much :), but I think that you could easily merge all of these without much of a detriment to reviewability:

* [jujutsu: remove `with lib`](https://github.com/NixOS/nixpkgs/pull/339702/commits/d5b78d3cc11b4ed278dc9f8dd5b7fb7962bf804a)
* [jujutsu: remove `rec`](https://github.com/NixOS/nixpkgs/pull/339702/commits/171489ac1a81f333241a2006421b18f3e759d7f8)
* [jujutsu: use `env`](https://github.com/NixOS/nixpkgs/pull/339702/commits/50ebb3a99f3938e18cf7783a7defd31b45ae5464)
* [jujutsu: remove unused `fetchpatch2` argument](https://github.com/NixOS/nixpkgs/pull/339702/commits/95b9708a696af57009fb1a7946ff3dad5e01f16e)
* [jujutsu: reorder arguments](https://github.com/NixOS/nixpkgs/pull/339702/commits/279e27754f473b8d724b505ddf9ffa954b6c366f)

I *prefer* the granularity I went with, but I’d struggle to complain about a PR containing a “jujutsu: clean up” commit that did all of these at once. I also think it’s basically okay to do minor fixes or clean‐ups in a version bump commit, for instance.
