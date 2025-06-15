From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 20:20:00 +0000
Message-ID: <416808.rc2148816121@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147351258@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147351258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2148816121
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +            const cutoff = new Date(await (async () => {
> +              // Always run for Pull Request triggers, no cutoff since there will be a single
> +              // response only anyway.
> +              if (context.payload.pull_request?.number) return 0
> +
> +              // Manually triggered via UI. Will fallthrough to the last option if the
> +              // updatedWithin parameter is not given.
> +              const updatedWithin = Number.parseInt(process.env.UPDATED_WITHIN, 10)

I don't think we need to validate that it's a number. `parseInt` will make sure nothing else is coming through. We could validate it to be within a certain range, aka below a certain max value. Although.. the worst thing that could happen is an action running for a few hours.

An alternative would be to set a lower time limit than the default of 6 hours for the whole job. Although with the concurrency group we're not running multiple jobs at the same time either, so I'd say the risk here is not big either.
