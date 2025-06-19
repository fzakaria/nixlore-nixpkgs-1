From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:19:43 +0000
Message-ID: <417957.rc2157488256@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156726299@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156726299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157488256
X-GitHub-Login: wolfgangwalther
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

> I'm wondering if we should add a Reusable Workflow or an Action to encapsulate it?

The problem with *local* actions is... they need a *checkout* before! If we do that, almost nothing is left to re-use, anymore.

I'm not 100% happy about this, yet - but I deferred to deal with that in more depth for now, because I'd like to do something about the codeowners first. This is the only "other" user of the get-merge-commit action. Once that's better integrated with the other workflows, it probably makes sense to re-think this action / re-usable workflow.
