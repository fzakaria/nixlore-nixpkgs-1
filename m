From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Fri, 15 Nov 2024 12:42:51 +0000
Message-ID: <356023.rc1843706535@nixpkgs.nixlore.dev>
In-Reply-To: <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1843706535
X-GitHub-Login: azuwis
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

Github Actions nowadays offers a 2nd 75G disk mounted as `/mnt`, and use a 4G `/mnt/swapfile` file as swap by default.

We can make use of `/mnt`, and free up disk space of `/`.

```suggestion
          sudo fallocate -l 10G /mnt/swapfile2
          sudo chmod 600 /mnt/swapfile2
          sudo mkswap /mnt/swapfile2
          sudo swapon /mnt/swapfile2
```
