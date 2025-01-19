From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Sun, 19 Jan 2025 13:48:48 +0000
Message-ID: <362006.rc1921559527@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1870924252@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1870924252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1921559527
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LUCI services and tools in Go";
> +    homepage = "https://chromium.googlesource.com/infra/luci/luci-go/";
> +    changelog = "https://chromium.googlesource.com/infra/luci/luci-go/+log?s=${commit}";
> +    license = with licenses; [ asl20 ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ gm6k ];

Conflicts can also happen with single-package changes. In this case, it doesn't seem to be a big issue since rebasing is cheap.

About reviewing, this might call for CI improvements. AFAIK, the CI can already determine if a package doesn't need a rebuild. It shouldn't be hard to also determine cases where `meta` evaluates to the same data structure as before, making it easy for reviewers to approve.
