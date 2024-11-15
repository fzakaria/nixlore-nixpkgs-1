From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Fri, 15 Nov 2024 19:34:53 +0000
Message-ID: <356023.rc1844365698@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1843244741@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1843244741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844365698
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,53 @@
> +name: Eval
> +
> +on: pull_request_target

The approval checks cannot be completely turned off unfortunately, the lowest setting is "Require approval for first-time contributors who are new to GitHub". I'm not sure what the setting was at, but last time we tried `pull_request` it was [quickly changed to `pull_request_target`](https://github.com/NixOS/nixpkgs/pull/254371).

Testing is a bit more annoying, but can be done by creating a separate PR, which is also more thorough, and I've been [doing](https://github.com/Infinisil-s-Test-Organization/nixpkgs/pulls?q=is%3Apr) [that](https://github.com/tweag/nixpkgs/pulls?q=is%3Apr) for a while. And if the PR that changes the workflow is not from a fork and instead using a Nixpkgs branch, we can also test it by making a separate PR against that branch.

And finally, `pull_request` wouldn't actually work here, because it would run without Nixpkgs secrets, which we need to request reviews (and just using `permissions: pull-requests: write` doesn't work, because it also needs permission to get org membership, because you can only request reviews from people that are in the org).

I'll take care to ensure there's a clear separation between potentially-malicious user input and secrets. This is indeed tricky as [seen before](https://github.com/NixOS/nixpkgs/pull/351446), but we have some good examples to learn from. I'd also appreciate @basti564 and 13x1's review here, and ideally also a link to the slides on GitHub Actions security you showed me at NixCon :)
