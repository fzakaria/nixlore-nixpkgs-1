From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 15:08:50 +0000
Message-ID: <416448.rc2145302987@nixpkgs.nixlore.dev>
In-Reply-To: <416448.rc2145161042@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev> <416448.rc2145161042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#discussion_r2145302987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -7,19 +7,14 @@ name: "Label PR"
> [...]
>      workflows:
>        - Review dismissed
>        - Review submitted
>      types: [completed]
>  
>  concurrency:
> -  group: ${{ inputs.caller }}-${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}
> +  group: Labels-${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}

This absolutely deserves explanation, yes. I don't like comments, because I feel like I'd need to repeat them on every concurrency group, aka in every workflow. Thus, I added a section to `.github/workflows/README.md`, which already contains other explanations of those more generic concepts for GHA.

While writing things up, I found another problem:
- Using `github.head_ref` for the distinction of different PRs is going to break in edge-cases: Namely, when two forks/users use the same head branch name and run their PRs' CI at the same time, they cancel each other. It's odd, because `github.head_ref` is mentioned in the GHA docs... but clearly `github.event.pull_request.number` is better, because it avoids that.
- Also, the removal of `github.run_id` in #415006 is not a good idea. We only used it as a fallback for `push` events before. But now we have `workflow_run` events as well - and those don't have PR info either. So We need to keep the run id fallback, otherwise those would cancel other workflow_run events across the board.

Lastly, because I was writing that up nicely in the readme, I decided to follow the pattern of `<running-workflow>-<triggering-workflow>-...` in all other workflows as well. Otherwise we run risk of turning a workflow into a reusable one later and forgetting to adjust the concurrency group, which would result in odd cancellations.
