From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 21:03:36 +0000
Message-ID: <418496.rc2159662926@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159548105@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159548105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159662926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -63,7 +66,7 @@ jobs:
>        - name: Build NixOS manual
>          if: |
>            contains(matrix.builds, 'manual-nixos') && !cancelled() &&
> -          (github.base_ref == 'master' || startsWith(github.base_ref, 'release-'))
> +          !contains(inputs.baseType, 'staging')

We might need to do that, yes. I originally started with outputs/inputs like `isBaseStaging` etc. - but due to odd boolean handling by GitHub Actions those would not work at all. Thus I came up with this - and I'm happy to discuss better naming and/or documentation. This will help identifying the underlying concepts. I had a hard time putting this into a sensible name at first.
