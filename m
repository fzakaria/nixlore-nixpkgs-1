From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:41:08 +0000
Message-ID: <416808.rc2147493969@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147427432@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147427432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147493969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +
> +            const cutoff = new Date(await (async () => {
> +              // Always run for Pull Request triggers, no cutoff since there will be a single
> +              // response only anyway.
> +              if (context.payload.pull_request?.number) return 0
> +
> +              // Manually triggered via UI. Will fallthrough to the last option if the
> +              // updatedWithin parameter is not given.

So the comment is meant as "if this condition is true-ish, it's triggered via UI". Aka `updatedWithin` is only passed via UI. So **not** related to "we made it past the last condition, so 'now' we're triggered via UI". Will make it slightly clearer in the comment.
