From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Wed, 19 Mar 2025 07:54:53 +0000
Message-ID: <391087.rc2002668690@nixpkgs.nixlore.dev>
In-Reply-To: <391087.rc2002089304@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.rc2002089304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002668690
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -0,0 +1,41 @@
> +name: Check that files are sorted
> +
> +on:
> +  pull_request_target:
> +    types: [opened, synchronize, reopened, edited]

I guess the situation could be different for nixfmt, in theory. You could have the same change in two slightly different versions of a file that would lead to different formatting, I assume. Not sure, though.

The thing is, that "edited" runs not only on base branch changes, but also whenever the PR title or description is changed etc. - so we should really only do this when needed.
