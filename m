From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:04:54 +0000
Message-ID: <349360.rc1807376617@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807376617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +    #       See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
> +    if pkg["source"] != "registry+https://github.com/rust-lang/crates.io-index":
> +        raise Exception("Only the default crates.io registry is supported.")
> +
> +    return f"https://crates.io/api/v1/crates/{pkg["name"]}/{pkg["version"]}/download"
> +
> +
> +def download_tarball(pkg: dict, out_dir: str):

```suggestion
def download_tarball(pkg: dict[str, Any], out_dir: str) -> None:
```
