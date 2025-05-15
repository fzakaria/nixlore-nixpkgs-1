From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 14:31:07 +0000
Message-ID: <406825.rc2091329735@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090376860@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090376860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091329735
X-GitHub-Login: winterqt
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

Yeah, good point, it doesn’t make much sense to separate them at this point — this was a relic of when I wasn’t ripping out the original eval step.
