From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 22:12:47 +0000
Message-ID: <396451.rc2032081546@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031786387@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031786387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032081546
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,35 @@
> [...]
> +        uses: cachix/install-nix-action@d1ca217b388ee87b2507a9a93bf01368bde7cec2 # v31.1.0
> +
> +      - name: Run zizmor 🌈
> +        run: |
> +          nix-build ci -A pkgs.zizmor
> +          ./result/bin/zizmor --format sarif . > results.sarif
> +        env:
> +          GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}

Yes, that was an oversight on my fault -- didn't think about it with the move to using the pinned Nixpkgs. Thanks, will fix.
