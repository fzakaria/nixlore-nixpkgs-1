From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-24.11] rustPlatform.fetchCargoVendor: init
Date: Fri, 06 Dec 2024 02:45:15 +0000
Message-ID: <362288.rc1872494658@nixpkgs.nixlore.dev>
In-Reply-To: <362288.patch.11cf000ad624@nixpkgs.nixlore.dev>
References: <362288@nixpkgs.nixlore.dev> <362288.patch.11cf000ad624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362288#discussion_r1872494658
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,284 @@
> [...]
> +
> +
> +def download_git_tree(url: str, git_sha_rev: str, out_dir: Path) -> None:
> +
> +    tree_out_dir = out_dir / "git" / git_sha_rev
> +    eprint(f"Fetching {url}#{git_sha_rev} -> git/{git_sha_rev}")
> +
> +    cmd = ["nix-prefetch-git", "--builder", "--quiet", "--url", url, "--rev", git_sha_rev, "--out", str(tree_out_dir)]

Also require https://github.com/NixOS/nixpkgs/pull/356415 to be backported after this PR?
