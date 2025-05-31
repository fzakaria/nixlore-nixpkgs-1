From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 13:38:20 +0000
Message-ID: <412068.rc2117856549@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2117823175@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2117823175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117856549
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,98 @@ jobs:
> [...]
> +          API_URL: /repos/${{ github.repository }}/actions/runs/${{ github.run_id }}/jobs
> +          GH_TOKEN: ${{ github.token }}
> +          PR_NUMBER: ${{ github.event.number }}
> +        run: |
> +          JOB_URL="$(gh api "$API_URL" --jq '.jobs[0].html_url')?pr=$PR_NUMBER"
> +          {
> +            cat trusted/ci/check-cherry-picks.md checked-cherry-picks.md
> +            echo -e "\n_Hint: The full diffs are also available in the [runner logs]($JOB_URL) with slightly better highlighting._"

Ah, nice catch. I forgot about this one - I will try to turn that into a `github-script` here already. Will have to see how dealing with the step summary works in there.
