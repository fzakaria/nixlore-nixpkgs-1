From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:07:48 +0000
Message-ID: <349360.rc1807376976@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807376976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +        pool.starmap(download_git_tree, ((url, git_sha_rev, out_dir) for git_sha_rev, url in git_sha_rev_to_url.items()))
> +
> +    if len(registry_packages) != 0:
> +        os.mkdir(os.path.join(out_dir, "tarballs"))
> +        # run download jobs in parallel
> +        pool.starmap(download_tarball, ((pkg, out_dir) for pkg in registry_packages))
> +
> +    pool.close()

```suggestion
    with mp.Pool(min(10, mp.cpu_count())) as pool:

      if len(git_packages) != 0:
          os.mkdir(os.path.join(out_dir, "git"))
          # run download jobs in parallel
          pool.starmap(download_git_tree, ((url, git_sha_rev, out_dir) for git_sha_rev, url in git_sha_rev_to_url.items()))

      if len(registry_packages) != 0:
          os.mkdir(os.path.join(out_dir, "tarballs"))
          # run download jobs in parallel
          pool.starmap(download_tarball, ((pkg, out_dir) for pkg in registry_packages))
```
