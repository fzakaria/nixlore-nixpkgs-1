From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 20:12:50 +0000
Message-ID: <416808.rc2148814669@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147351258@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147351258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2148814669
X-GitHub-Login: MattSturgeon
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

Since this counts as user-input, should there be a validation step?

```yaml
- name: Validate updatedWithin input
  if: inputs.updatedWithin
  run: |
    # TODO: assert that it is a number
```

Not super critical, since the user input is always coming from someone with `actions: write` permission (i.e. a committer)
