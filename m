From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:00:31 +0000
Message-ID: <417957.rc2157469679@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156717529@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156717529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157469679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
>      uses: ./.github/workflows/build.yml
>      secrets:
>        CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +    with:
> +      mergedSha: ${{ needs.prepare.outputs.mergedSha }}
> +
> +  # This job's only purpose is to serve as a target for the "Required Status Checks" branch
> +  # protection rule. It depends on all the jobs that are required to pass. If all tests pass, it

Yeah, you're right. I was using the term branch protection rule imprecisely. I'll use the term "branch ruleset" now, that's how they describe it in the UI.
