From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 20:33:35 +0000
Message-ID: <421839.rc2180923567@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180923567
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -329,27 +339,26 @@ jobs:
>                if (context.payload.pull_request) {
>                  await handle(context.payload.pull_request)
>                } else {
> -                const workflowData = (await github.rest.actions.listWorkflowRuns({
> +                const last_run = (await github.rest.actions.listWorkflowRuns({

Nit: other variables so far have been using camelCase
