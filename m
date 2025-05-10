From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: Use ARM runners
Date: Sat, 10 May 2025 16:58:32 +0000
Message-ID: <405943.rc2083239437@nixpkgs.nixlore.dev>
In-Reply-To: <405943.patch.d3e4865b107e@nixpkgs.nixlore.dev>
References: <405943@nixpkgs.nixlore.dev> <405943.patch.d3e4865b107e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405943#discussion_r2083239437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -93,10 +93,10 @@ jobs:
> [...]
> -          sudo fallocate -l 10G /swapfile
> -          sudo chmod 600 /swapfile
> -          sudo mkswap /swapfile
> -          sudo swapon /swapfile
> +          sudo fallocate -l 10G /swap
> +          sudo chmod 600 /swap
> +          sudo mkswap /swap
> +          sudo swapon /swap

The x86 runners have a swap file at `/mnt/swapfile`, so `/swapfile` is available. The arm runners have it at `/swapfile` already, so we create another one at `/swap`.
