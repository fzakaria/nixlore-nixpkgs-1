From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 20:54:03 +0000
Message-ID: <417957.rc2157650862@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156719053@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156719053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157650862
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    # If you need to add or remove jobs from the list of required status checks, modify this list.
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.

> E.g. my nix-config rule looks like: [...]
> 
> and is exported as:
> ```json
> "required_status_checks": [
>   {
>     "context": "Success",
>     "integration_id": 15368
>   }
> ]
> ```
> 
> For reference, the workflow job is defined as:
> ```yaml
> check-success:
>   name: Success
> ```

Just following up on this, I asked @GaetanLepage to export Nixvim's ruleset.

For comparison, Nixvim's "require status checks" rule is exported as:

```json
"required_status_checks": [
  {
    "context": "buildbot/nix-build",
    "integration_id": 920387
  },
  {
    "context": "buildbot/nix-eval",
    "integration_id": 920387
  }
]
```

Notice the different `integration_id`.

I'm still unsure if the `integration_id` is actually used when filtering status checks to see if the rule is satisfied. It could just be there for displaying a fancy icon in the "X pending checks" list :eyes:
