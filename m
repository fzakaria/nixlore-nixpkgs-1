From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 16:14:49 +0000
Message-ID: <425516.rc2213773561@nixpkgs.nixlore.dev>
In-Reply-To: <425516.patch.476ea979028c@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.patch.476ea979028c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213773561
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -18,19 +19,31 @@ For new packages please briefly describe the package or provide a link to its ho
>  - For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>    - [ ] `sandbox = relaxed`
>    - [ ] `sandbox = true`
> +- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)

Ignoring my criticism about the increasing length of the inline comments for now, I'd like to give feedback on the core concept of this PR: The split into two sections. I think this is a great idea, but the current split falls short of what could be achieved.

I suggest the following split:

Part 1 (in this order):
- Fits contributing
- Tested basic functionality
- Run nixpkgs-review / nixpkgs-review-gha

Part 2:
- Everything else

My reasoning is as follows:
- The big majority of PRs, especially for early contributors, are package things. Part 1 is mostly relevant for packages.
- All steps in part 1 can be done unconditionally. They always apply. Maybe the nixpkgs-review comes back empty for refactors or nixos changes - but that's not important. Better run one one time too often, than not enough.
- The whole "platforms" thing is not important, if we have the result of a nixpkgs-review-gha run available.
- The sandbox stuff will probably be removed anyway.
- Most importantly: **These steps in part 1 can be done by the author and give great feedback immediately**

PRs will progress much quicker if new contributors do all of these steps and get instant feedback because they have the contributing guidelines as the very first, most important point. They get instant feedback from running the binary. They get instant feedback from running nixpkgs-review-gha themselves - without having some reviewer point out really late in the cycle that this doesn't build on other platforms. A lot of basic problems can be avoided upfront this way.

Also, the whole part 2 is the one that sometimes applies and sometimes doesn't. It needs judgement. That's not for new contributors. That can be done by reviewers with more experience.

With this line of thought, I'd argue we should make them two headers. We can name them something like:
- `## Things done by the author`
- `## Things done by the reviewer/committer`

Not 100% happy with the exact naming, yet, but you should get the idea. The thing is: With a clear indication of "this is for you, PR author!" we might not need all those wordy inline comments. It should become clear immediately, what needs attention.

Or maybe the headlines are better as:
- `## Things done when creating the PR (required)`
- `## Things done during review (if applicable)`

Something like that?

Edit:

TLDR: If you make a split, give the split a name. If you give it a name, you need a clear concept of what each part "is".
