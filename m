From: "TheGiraffe3" <TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Wed, 18 Dec 2024 05:32:27 +0000
Message-ID: <366046.rc1889640021@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1889640021
X-GitHub-Login: TheGiraffe3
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
> +      - uses: actions/create-github-app-token@5d869da34e18e7287c1daad50e0b8ea0f506ce69 # v1.11.0

Why not just use v1.11.0 instead of a commit hash if they are the same thing?
