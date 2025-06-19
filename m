From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 10:58:34 +0000
Message-ID: <417957.rc2156726299@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.9422f30e470d@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.9422f30e470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156726299
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/push.yml b/.github/workflows/push.yml
> @@ -18,12 +18,32 @@ on:
> [...]
> +        with:
> +          sparse-checkout: |
> +            ci/supportedSystems.json
> +
> +      - name: Load supported systems
> +        id: systems
> +        run: |
> +          echo "systems=$(jq -c <ci/supportedSystems.json)" >> "$GITHUB_OUTPUT"

This is nearly identical to `PR / prepare`, just with fewer outputs.

I'm wondering if we should add a Reusable Workflow or an Action to encapsulate it?

A `workflow_call` would add an unnecessary addition path-level to the status check though: `PR / prepare / prepare` (right?)

And this is so simple having it duplicated isn't really an issue currently.
