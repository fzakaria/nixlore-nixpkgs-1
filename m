From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Fri, 23 May 2025 07:01:05 +0000
Message-ID: <400934.rc2103940428@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2068131588@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2068131588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2103940428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.
> 
> -- When adding yourself as maintainer in the same pull request, make a separate
> -  commit with the message `maintainers: add <handle>`.
> -  Add the commit before those making changes to the package or module.
> -  See [Nixpkgs Maintainers](./maintainers/README.md) for details.
> +- Check for unnecessary whitespace with `git diff --check` before committing.

> I don't understand why those are relevant. We changed it, so that `treefmt` is the only entrypoint to all of the formatting needs, for both CI and locally. So users should really not need to know about the implementation details of that, aka that nixfmt or editorconfig-checker are run. After all, there is also keep-sorted and actionlint in that, too. And possibly more in the future.
> 
> Note that there is a whole formatting section in the same file, which does already talk about nixfmt and editorconfig separately.

Hmm it's just that I personally use only editorconfig and I run nixfmt manually without treefmt, so I thought it'd be correct to delve into the details of it a bit in this sentence. However indeed if the details of this are explained thoroughly somewhere else, it might be wiser to reference to that section instead of mentioning only `git diff --check` which is for sure not enough to adhere to the complete list of formatting rules.
