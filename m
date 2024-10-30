From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Wed, 30 Oct 2024 23:25:42 +0000
Message-ID: <349360.rc1823588488@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1823023668@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1823023668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1823588488
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,284 @@
> [...]
> +        source_info = parse_git_source(pkg["source"])
> +        git_sha_rev_to_url[source_info["git_sha_rev"]] = source_info["url"]
> +
> +    out_dir.mkdir(exist_ok=True)
> +    shutil.copy(lockfile_path, out_dir / "Cargo.lock")
> +
> +    # create a pool with at most 10 concurrent jobs
> +    with mp.Pool(min(10, mp.cpu_count())) as pool:

Looked up [the docs](https://docs.python.org/3/library/multiprocessing.html#module-multiprocessing.pool) and the default value for the number of processes seems to be [os.cpu_count()](https://docs.python.org/3/library/os.html#os.cpu_count) for `python<=3.12` and [os.process_cpu_count()](https://docs.python.org/3/library/os.html#os.process_cpu_count) for `python>=3.13`.

Based on this info, I would say that we should use the current clamping method.

(I'm assuming `multiprocessing.cpu_count()` is the same as `os.cpu_count()`)
