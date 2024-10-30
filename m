From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Wed, 30 Oct 2024 19:44:59 +0000
Message-ID: <349360.rc1823283727@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1823023668@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1823023668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1823283727
X-GitHub-Login: emilazy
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

I think `min` was misread as `max`.
