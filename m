From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 12:35:15 +0000
Message-ID: <415259.c2970257222@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2970257222
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So one thing that happens: External or first-time contributors (only saw it for the latter, not sure, yet) can't run those `pull_request_review` workflows unless someone approves the workflow to run. Example: [NixOS/nixpkgs/actions/runs/15632302375](https://github.com/NixOS/nixpkgs/actions/runs/15632302375).

This is annoying, I expect "require approval" is enabled because some workflow events are insecure when run from untrusted forks; the same reason [`pull_request_target`](https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#pull_request_target) is preferred over `pull_request`.

I assume the scenario GitHub is protecting us from is a user modifying a `pull_request_review` workflow on their fork, so that when run it does something unexpected that _our_ non-fork workflow wouldn't?

I believe users could also add _entirely new_ workflows to their fork and run them on PRs to the main repo, if not for these security settings?

Although from a security perspective there's little difference between a fork having additional workflows and a fork having modified workflows.

The details are documented under [`pull_request_review`](https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows#pull_request_review). They actually explicitly mention:

> When a first-time contributor submits a pull request to a public repository, a maintainer with write access may need to approve running workflows on the pull request. For more information, see [Approving workflow runs from public forks](https://docs.github.com/en/actions/managing-workflow-runs/approving-workflow-runs-from-public-forks).

Based on that wording, it sounds like `pull_request_target` would also not trigger on events in forks, but IIUC that's not correct because the workflow is read from the non-fork repo for `_target` events?
