From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 21 Dec 2024 11:56:03 +0000
Message-ID: <366046.rc1894611331@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1894611331
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -217,6 +224,14 @@ jobs:
>        pull-requests: write
>        statuses: write
>      steps:
> +      # See ./codeowners-v2.yml, reuse the same App because we need the same permissions
> +      # Can't use the token received from permissions above, because it can't get enough permissions

In https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1893976075 @FliegendeWurst mentioned that a single app can only request review from 15 reviewers.

How does this then interact with the codeowners reviewer request?

We should make sure that codeowners are **always** requested - and are not silently ignored because of the reviewer limit when the maintainers had been requested before.

We probably need two apps here.
