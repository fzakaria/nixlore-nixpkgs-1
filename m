From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 18:35:25 +0000
Message-ID: <396451.rc2031793058@nixpkgs.nixlore.dev>
In-Reply-To: <396451.r2747689930@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.r2747689930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2031793058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,35 @@
> +name: Check GitHub Actions with zizmor
> +
> +on:
> +  push:
> +    branches: ["master", "release-**", "staging-**"]

(blocking)

In `eval.yml` we have a similar list of branches for a `push` event:

```
  push:
    # Keep this synced with ci/request-reviews/dev-branches.txt
    branches:
      - master
      - staging
      - release-*
      - staging-*
      - haskell-updates
      - python-updates
```

We should do the same here, including the comment to keep sync.

Otherwise we risk having people merge stuff into haskell-updates or python-updates accidentally and then block those big PRs.
