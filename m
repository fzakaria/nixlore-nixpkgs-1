From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:36:51 +0000
Message-ID: <416808.rc2147492933@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147352326@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147352326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147492933
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -6,12 +6,16 @@
> [...]
> -    workflows:
> -      - Review dismissed
> -      - Review submitted
> -    types: [completed]
> +  workflow_dispatch:
> +    inputs:
> +      updatedWithin:
> +        description: 'Updated within [h]'

Changed it to `[hours]`. We have the space, so can just as well make it a tad clearer.
