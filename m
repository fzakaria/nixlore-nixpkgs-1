From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 14:55:46 +0000
Message-ID: <399775.rc4272428774@nixpkgs.nixlore.dev>
In-Reply-To: <399775.rc4270194515@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.rc4270194515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4272428774
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -62,112 +219,151 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
> [...]
> +            out_path = out_dir / make_tarball_relpath(pkg)
> 
> -    # fetch git trees sequentially, since fetching concurrently leads to flaky behaviour
> -    if len(git_packages) != 0:
> -        (out_dir / "git").mkdir()
> -        for git_sha_rev, url in git_sha_rev_to_url.items():
> -            download_git_tree(url, git_sha_rev, out_dir)
> +            future = executor.submit(download_crate_tarball, session, url, out_path, pkg.checksum)

Added a new commit where each thread is given its own session.
Doesn't seem to slow down / speed up the status quo, but hopefully it's safer.
