From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 11:22:51 +0000
Message-ID: <417957.rc2156765184@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156765184
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +      mergedSha: ${{ needs.prepare.outputs.mergedSha }}
> +
> +  # This job's only purpose is to serve as a target for the "Required Status Checks" branch
> +  # protection rule. It depends on all the jobs that are required to pass. If all tests pass, it
> +  # doesn't run itself, because "skipped by conditional" counts as "success" in terms of those
> +  # branch protection rules.
> +  # However, if any of the previous jobs fails, this will run and fail itself as well - and thus
> +  # prevent from merging the Pull Request.

Editing pass on this paragraph:

```suggestion
  # This job's only purpose is to serve as a target for the "Required Status Checks" ruleset.
  # It "needs" all the jobs that should block merging a PR. If they pass, it is skipped —
  # which counts as "success" for purposes of the ruleset.
  # However, if any of them fail, this job will also fail — thus blocking the ruleset.
```
