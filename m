From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: avoid potential script injection attack
Date: Thu, 21 Nov 2024 08:00:51 +0000
Message-ID: <357753.rc1851536370@nixpkgs.nixlore.dev>
In-Reply-To: <357753.patch.f80720823b65@nixpkgs.nixlore.dev>
References: <357753@nixpkgs.nixlore.dev> <357753.patch.f80720823b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357753#discussion_r1851536370
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -85,11 +85,13 @@ jobs:
> [...]
> +          MATRIX_SYSTEM: ${{ matrix.system }}
>          run: |
>            nix-build nixpkgs/ci -A eval.singleSystem \
> -            --argstr evalSystem ${{ matrix.system }} \
> +            --argstr evalSystem "$MATRIX_SYSTEM" \
>              --arg attrpathFile ./paths/paths.json \
> -            --arg chunkSize 10000
> +            --arg chunkSize 9000

Can we first just merge the first commit: https://github.com/NixOS/nixpkgs/pull/357800
