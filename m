From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Wed, 30 Oct 2024 19:39:31 +0000
Message-ID: <349360.rc1823273330@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1823023668@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1823023668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1823273330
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

I used min(10,x) to clamp x to not be greater than 10.
I could change it to 7. Maybe I should look at cargo's implementation.

If we just use 10 or 7 without considering the core count will it know automatically not to try more things it can handle? I'll probably have to read the docs of multiprocessing to know for sure.
