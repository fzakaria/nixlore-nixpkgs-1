From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Wed, 11 Jun 2025 07:46:15 +0000
Message-ID: <415259.rc2139446402@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2138722755@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2138722755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2139446402
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -23,8 +32,113 @@ jobs:
> [...]
> +          script: |
> +            const run_id = (await github.rest.actions.listWorkflowRuns({
> +              owner: context.repo.owner,
> +              repo: context.repo.repo,
> +              workflow_id: 'eval.yml',
> +              event: 'pull_request_target',
> +              head_sha: context.payload.pull_request?.head.sha ?? context.payload.workflow_run.head_sha
> +            })).data.workflow_runs[0]?.id

> Is this `data.workflow_runs[0]` going to miss out on runs because they got cancelled?

So, since this fetches the workflow runs for a specific commit SHA, it's unlikely to get to a state where Labels has not been cancelled, but Eval has been. I think this can only happen:
- in the previously discussed case of multiple PRs from the same head commit
- when manually cancelling / re-running an Eval workflow

I can't find any docs for it, but my understanding is, that the latest workflow runs always come first on this endpoint. This is also what the following returns for me:

```
gh api -X GET /repos/philiptaron/nixpkgs/actions/workflows/eval.yml/runs -f head_sha=cbdb3a4b562e2004449fbabd2bbd2dabdb9d81dd
```

This the commit you opened two PRs in your fork for. It shows one completed and one cancelled run - but the completed comes first and is `[0]`.

There are several discussions about it, too: https://github.com/orgs/community/discussions/24372, https://github.com/orgs/community/discussions/157545 - they all state the same practical results.
 
> Sorry that I'm using you like a learning machine instead of doing the experimentation myself. This is a crazy-complicated system!

No problem, those questions help shape my own understanding massively, too. It's not so complicated actually - but just really annoying to test. Having to set up a fork the right way, pushing to it etc. - it would be so much better if there was some kind of local way to test those workflows...
