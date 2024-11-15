From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Fri, 15 Nov 2024 12:48:38 +0000
Message-ID: <356023.rc1843712852@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1843706535@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1843706535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1843712852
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

I can try it out, but are you sure? The [docs](https://docs.github.com/en/actions/using-github-hosted-runners/using-github-hosted-runners/about-github-hosted-runners#standard-github-hosted-runners-for-public-repositories) say that standard public runners only have 14GB, while only the some [larger runners](https://docs.github.com/en/actions/using-github-hosted-runners/using-larger-runners/about-larger-runners#specifications-for-general-larger-runners) seem to have 75GB, and I can't find any other reference.
