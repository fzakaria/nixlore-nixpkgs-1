From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:08:05 +0000
Message-ID: <349360.rc1807377198@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807377198
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +        os.mkdir(os.path.join(out_dir, "tarballs"))
> +        # run download jobs in parallel
> +        pool.starmap(download_tarball, ((pkg, out_dir) for pkg in registry_packages))
> +
> +    pool.close()
> +
> +
> +def get_manifest_metadata(manifest_path: str):

```suggestion
def get_manifest_metadata(manifest_path: str) -> dict[str, Any]
```
