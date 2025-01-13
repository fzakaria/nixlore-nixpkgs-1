From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 19:39:36 +0000
Message-ID: <372475.c2588034281@nixpkgs.nixlore.dev>
In-Reply-To: <372475@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#issuecomment-2588034281
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reviewed it for now. Clever! Though also rather messy 😅, so I'm a bit undecided whether we should have this.

It's the least messy, at least by output, that I could make it :D, but yes I agree.

> * Doesn't run CI when PR title/body is changed.
>       
>   * Less resource usage
>   * No more waiting for CI in such cases.

This happens quite frequently to me, when I'm merging backport PRs. Building and testing stuff, then going through a final check of the changelog.. yeah all, good set the checkmark "acceptable for release".. ah, damn CI is running again.

I merge in those cases and don't wait for CI, but I'll always get error notifications, because those jobs can't finish when the PR's branch is suddenly gone.

> * Duplicated parts in the workflows
> 
> * More complexity

My idea was to come back with more of the same. In this case it's technically a "correctness" issue, so I did that first.

But I also think the following is quite annoying:

![20250113-202912-375807953](https://github.com/user-attachments/assets/e4ae34ad-5f9b-4746-a499-cc6b0708a276)

I have a ton of checks.. and those visible at the top are **always** a list of "get-merge-commit", because we run this so often.

With the same approach as in edited-base.yml, i.e. calling those other workflows via workflow_call, we could run the merge-commit job **once** and pass the result to all other workflows. This would give us much less cluttered output.

One more step would then be to collect most of the small "check" jobs into a single job, so it only appears once. I really don't need to see maintainers-sorted, nix-format, nixf-tidy, editorconfig etc. etc. all in separate jobs in the list. They are almost never failing and I could easily look it up which step failed.

My goal: Make the "check list" usable without scrolling. Not everything, but at least have useful information at the top already.

We could probably make this a bit easier to understand in the `workflows` folder, if we went a step further, made all actual jobs be called by `workflow_call` only. Then put them into a `jobs` folder or so, and have only those "trigger workflows" in the `workflows` folder.

Doing it this way would also give us a nice overview of: One file has all the jobs that will run on a branch push, one file has all the jobs that will run on a PR, ... Potentially easier to reach consistent results with that.

> Based on that, and unless I'm missing anything, I don't feel inclined to have this.

Hopefully my vision above changes your mind ;)

Or.. maybe you have other ideas about the issues mentioned?
