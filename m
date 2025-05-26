From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Mon, 26 May 2025 16:42:21 +0000
Message-ID: <411160.rc2107643466@nixpkgs.nixlore.dev>
In-Reply-To: <411160.rc2107638458@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.rc2107638458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2107643466
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -279,7 +280,7 @@ jobs:
>            permission-pull-requests: write
>  
>        - name: Requesting maintainer reviews
> -        if: ${{ steps.app-token.outputs.token && github.repository_owner == 'NixOS' }}
> +        if: ${{ steps.app-token.outputs.token }}

Nope, that's removed on purpose in the first commit. This makes it possible to test this in forks as well, as long as you set up the GitHub App respectively. If you don't, it will be skipped.
