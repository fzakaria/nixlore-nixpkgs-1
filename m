From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 11:18:32 +0000
Message-ID: <415259.rc2135540588@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2135540588
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review-dismissed.yml b/.github/workflows/review-dismissed.yml
> @@ -0,0 +1,13 @@
> [...]
> +
> +permissions: {}
> +
> +jobs:
> +  trigger:
> +    runs-on: ubuntu-24.04-arm
> +    steps:
> +      - run: echo This is a no-op only used as a trigger for workflow_run.

This is already adding some useful context, but maybe a comment could go further and explicitly mention that this PR exists to indirectly trigger the `dismissed-review.yml` workflow?

Not strictly necessary, since it should be _fairly_ clear already given how empty this workflow is and how the other workflow has `on: workflow_run` :thinking:
