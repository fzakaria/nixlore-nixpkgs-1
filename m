From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Sat, 16 Nov 2024 07:48:40 +0000
Message-ID: <356023.rc1844931401@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1844925984@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1844925984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844931401
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,53 @@
> [...]
> +
> +      - name: Enable swap
> +        if: env.mergedSha
> +        run: |
> +          sudo fallocate -l 10G /swapfile
> +          sudo chmod 600 /swapfile
> +          sudo mkswap /swapfile
> +          sudo swapon /swapfile

I'll change it such that we have a constant chunk size, so that we effectively have an upper limit to memory usage. Then we definitely don't need swap :)
