From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:10:15 +0000
Message-ID: <349360.rc1807379709@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807379709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +        res = try_get_crate_manifest_path_from_mainfest_path(manifest_path, crate_name)
> +        if res is not None:
> +            return res
> +
> +    raise Exception(f"Couldn't find manifest for crate {crate_name} inside {tree}.")
> +
> +
> +def create_vendor(vendor_staging_dir: str, out_dir: str):

```suggestion
def create_vendor(vendor_staging_dir: str, out_dir: str) -> None:
```
