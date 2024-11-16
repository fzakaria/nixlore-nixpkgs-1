From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Sat, 16 Nov 2024 20:12:50 +0000
Message-ID: <356385.rc1845232204@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#discussion_r1845232204
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -119,7 +120,7 @@ def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
>      shutil.copy(lockfile_path, out_dir / "Cargo.lock")
>  
>      # create a pool with at most 10 concurrent jobs
> -    with mp.Pool(min(10, mp.cpu_count())) as pool:
> +    with mp.Pool(min(1, mp.cpu_count())) as pool:

By the way I think you should tone this down. I got an error a while ago saying connection limits have exceeded. Happened only once though.
