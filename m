From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 01:56:49 +0000
Message-ID: <406825.rc2090055550@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090055550
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/release-checks.yml b/.github/workflows/release-checks.yml
> @@ -0,0 +1,150 @@
> [...]
> +
> +      - name: Get first eval run id
> +        id: evalRunId
> +        run: |
> +          # Get the latest eval.yml workflow run for the head commit
> +          if ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/eval.yml/runs \
> +            -f head_sha="$HEAD_SHA" \
> +            --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]') \

I guess in the case of a PR touching `eval.yml`, this (and the process job) will just grab whichever of the two `eval.yml`s ran first (either `pull_request_target` or `pull_request`), right? It's probably not worth adding any more logic to handle that, though, given how rare it'll be that we make breaking changes to eval like I'm doing here.
