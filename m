From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:28:56 +0000
Message-ID: <406825.rc2090376860@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.be3b40fe0c2d@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.be3b40fe0c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090376860
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,7 +53,7 @@ jobs:
>          env:
>            MATRIX_SYSTEM: ${{ matrix.system }}
>          run: |
> -          nix-build nixpkgs/ci -A eval.singleSystem \
> +          nix-build nixpkgs/ci -A eval.releaseChecks.eval \

This commit also needs more explanation. It would be good to at least mention what the difference between those two is, and why that change is needed.

The next question will then immediately be: Why can we not make `eval.singleSystem` behave the same way?

Or put differently: Right now, there will be a difference between what CI will run for the main eval job and what you can run locally, because one will use `eval.singleSystem` and the other will use `eval.releaseChecks.eval`. I think there shouldn't be a difference, we want a really simple way of running the same as in CI locally.
