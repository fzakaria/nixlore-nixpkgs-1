From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:09:08 +0000
Message-ID: <349360.rc1807378955@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807378955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +
> +def try_get_crate_manifest_path_from_mainfest_path(manifest_path: str, crate_name: str) -> str | None:
> +    metadata = get_manifest_metadata(manifest_path)
> +    crate_manifest_path = next((pkg["manifest_path"] for pkg in metadata["packages"] if pkg["name"] == crate_name), None)
> +    return crate_manifest_path
> +
> +
> +def find_crate_manifest_in_tree(tree: str, crate_name: str):

```suggestion
def find_crate_manifest_in_tree(tree: str, crate_name: str) -> str | None
```
