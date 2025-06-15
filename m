From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:39:33 +0000
Message-ID: <416808.rc2147493490@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147350896@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147350896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147493490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> -            } else {
> -              pull_requests = [ context.payload.pull_request ]
> +            const artifactClient = new DefaultArtifactClient()
> +
> +            const cutoff = new Date(await (async () => {
> +              // Always run for Pull Request triggers, no cutoff since there will be a single
> +              // response only anyway.
> +              if (context.payload.pull_request?.number) return 0

The intention is to return a very small thing, that will effectively disable the cutoff comparison for the PR-event case. So `0` will turn into `Date(0)`, which is 1970, which will surely do that.
