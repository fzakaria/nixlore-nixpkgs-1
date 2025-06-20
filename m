From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 20:59:46 +0000
Message-ID: <418496.rc2159659495@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159551945@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159551945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159659495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -81,7 +84,7 @@ jobs:
>        - name: Upload NixOS manual
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
> -          (github.base_ref == 'master' || startsWith(github.base_ref, 'release-'))
> +          !contains(inputs.baseType, 'staging')

This condition would go away once we're able to do #416241. Thus, I think it's better to keep it simple and repeated right now.
