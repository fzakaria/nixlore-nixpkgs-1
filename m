From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required status checks and merge queues
Date: Wed, 10 Sep 2025 17:45:01 +0000
Message-ID: <424273.c3275938226@nixpkgs.nixlore.dev>
In-Reply-To: <424273@nixpkgs.nixlore.dev>
References: <424273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424273#issuecomment-3275938226
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: [as of today](https://github.com/NixOS/org/pull/149), we now also require [Merge Queues](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request-with-a-merge-queue) on PRs targeting `master`.

For the most part, **you shouldn't notice much difference to your workflow**; just click "Merge when ready" instead of "Merge".

You can monitor PRs in the queue at [Branches -> master -> View merge queue](https://github.com/NixOS/nixpkgs/queue/master) (also linked at the bottom of PRs), and see the required status checks for enqueued PRs running at [Actions -> Merge Group](https://github.com/NixOS/nixpkgs/actions/workflows/merge-group.yml).

Note that these new requirements mean you can't merge using `git push`; instead if you prefer the CLI, you can use `gh pr merge`.

This also means that PRs targeting `master` can only be merged using "merge commits"; "squash merges" and "rebase merges" cannot be used with merge queues.[^1][^2]

*FAO: @wolfgangwalther*

Maybe we should consider re-writing this issue to cover all basic ruleset requirements (at least, "required status checks" and "merge queues")? That way there is a single pinned issue covering both of these requirements.

This comment can be deleted if merge queues are incorporated into the issue's title & description.

[^1]: More specifically, Merge Queues must be configured to use one of GitHub's merge methods. We've configured them to use "merge commits".
[^2]: Off topic: there's also separate discussion on whether squash and rebase merge methods should be disabled on other branches: https://github.com/NixOS/org/issues/135
