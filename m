From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] workflows: small refactors
Date: Sun, 12 Jan 2025 12:35:09 +0000
Message-ID: <371216.rc1912441747@nixpkgs.nixlore.dev>
In-Reply-To: <371216.patch.51b8ad219198@nixpkgs.nixlore.dev>
References: <371216@nixpkgs.nixlore.dev> <371216.patch.51b8ad219198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371216#discussion_r1912441747
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
> @@ -15,15 +15,11 @@ on:
> [...]
> +  pull-requests: write  # for peter-evans/create-or-update-comment to create or update comment
>  
>  jobs:
>    periodic-merge:
> -    permissions:
> -      contents: write  # for devmasx/merge-branch to merge branches
> -      pull-requests: write  # for peter-evans/create-or-update-comment to create or update comment
> -    if: github.repository_owner == 'NixOS'

I'm assuming https://github.com/NixOS/nixpkgs/pull/371216#issuecomment-2585716064 is because the `jobs.<name>.if`s on the 6h & 24h workflows were removed?
