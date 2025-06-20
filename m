From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Fri, 20 Jun 2025 10:46:45 +0000
Message-ID: <417957.rc2158661403@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2158631270@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2158631270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2158661403
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,67 @@ jobs:
> [...]
> +    # WARNING:
> +    # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
> +    # This would prevent all PRs from merging.
> +    name: no PR failures
> +    if: ${{ failure() }}
> +    runs-on: ubuntu-24.04-arm
> +    steps:
> +      - run: exit 1

> Alternatively, we could merge it optimistically

I'd say let's do that, yes. It's not going to do any harm if unused - especially with the new naming that doesn't say anything about "required" anymore.
