From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:05:25 +0000
Message-ID: <349360.rc1807376688@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807376688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +
> +    tarball_out_dir = os.path.join(out_dir, "tarballs", filename)
> +    eprint(f"Fetching {url} -> tarballs/{filename}")
> +
> +    download_file_with_checksum(url, tarball_out_dir, expected_checksum)
> +
> +
> +def download_git_tree(url: str, git_sha_rev: str, out_dir: str):

```suggestion
def download_git_tree(url: str, git_sha_rev: str, out_dir: str) -> None:
```
