From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labeler: fix conditionals
Date: Sun, 04 May 2025 17:23:10 +0000
Message-ID: <404152.rc2072667343@nixpkgs.nixlore.dev>
In-Reply-To: <404152.patch.e67623596d0f@nixpkgs.nixlore.dev>
References: <404152@nixpkgs.nixlore.dev> <404152.patch.e67623596d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404152#discussion_r2072667343
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -20,22 +20,40 @@ jobs:
> [...]
>        - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
> -        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"
> +        if: |
> +          github.event.pull_request.head.repo.owner.login != 'NixOS' || !(
> +            github.head_ref == "haskell-updates" ||
> +            github.head_ref == "python-updates" ||
> +            github.head_ref == "staging-next" ||
> +            startsWith(github.head_ref, "staging-next-")

Seems like this also fails, because GitHub Actions doesn't like double quotes?

The Labeler actions are failing with `The workflow is not valid. .github/workflows/labels.yml (Line: 23, Col: 13): Unexpected symbol: '"haskell-updates"'.` right now.
