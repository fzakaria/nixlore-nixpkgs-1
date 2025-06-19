From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 20:56:37 +0000
Message-ID: <417957.rc2157652696@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156738639@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156738639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157652696
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.
> +    name: required to merge

`gate for merge` looks the best to me.
