From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:56:21 +0000
Message-ID: <406825.rc2090423335@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090055550@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090055550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090423335
X-GitHub-Login: wolfgangwalther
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

The api docs mention that there is a query parameter `event`, which you could set to the current event, either `pull_request` or `pull_request_target` to get the correct run?

https://docs.github.com/en/rest/actions/workflow-runs?apiVersion=2022-11-28#list-workflow-runs-for-a-repository
