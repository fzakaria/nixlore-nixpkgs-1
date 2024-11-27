From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Wed, 27 Nov 2024 22:29:30 +0000
Message-ID: <330567.rc1861306881@nixpkgs.nixlore.dev>
In-Reply-To: <330567.r2466037991@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.r2466037991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1861306881
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -68,6 +68,9 @@ jobs:
>      strategy:
>        matrix:
>          system: ${{ fromJSON(needs.attrs.outputs.systems) }}
> +        subpackages:
> +          - null
> +          - pkgsLLVM

I really don't think we should use this file to specify what should be evaluated! What motivates this instead of `recurseIntoAttrs`?
