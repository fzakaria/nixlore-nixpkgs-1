From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: replace API calls from bash with github-script
Date: Sat, 31 May 2025 13:30:28 +0000
Message-ID: <412659.rc2117846808@nixpkgs.nixlore.dev>
In-Reply-To: <412659.patch.e344fdcc2676@nixpkgs.nixlore.dev>
References: <412659@nixpkgs.nixlore.dev> <412659.patch.e344fdcc2676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659#discussion_r2117846808
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -212,57 +211,75 @@ jobs:
> [...]
> +              ' — Rebuild: ' + [
> +                `linux ${changed.rebuildCountByKernel.linux}`,
> +                `darwin ${changed.rebuildCountByKernel.darwin}`
> +              ].join(', ')
> +
> +            const { serverUrl, repo, runId, payload } = context
> +            const target_url =
> +              `${serverUrl}/${repo.owner}/${repo.repo}/actions/runs/${runId}?pr=${payload.pull_request.number}`

This is the spot where we'd link to ([say](https://discourse.nixos.org/t/nixpkgs-dev-a-link-shortener-for-nixpkgs/38284)) https://nixpkgs.dev/pr/logs/ if we ran a separate run visualization service. It happens to be linking back to GitHub today.
