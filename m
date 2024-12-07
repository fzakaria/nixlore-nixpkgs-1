From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sat, 07 Dec 2024 21:32:26 +0000
Message-ID: <282798.rc1874567033@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.60fe18631367@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.60fe18631367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1874567033
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -205,13 +205,14 @@ def extract_crate_tarball_contents(tarball_path: Path, crate_out_dir: Path) -> N
>  def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
>      lockfile_path = vendor_staging_dir / "Cargo.lock"
>      out_dir.mkdir(exist_ok=True)
> +    (out_dir / "registory").mkdir(exist_ok=True)

```suggestion
    (out_dir / "registry").mkdir(exist_ok=True)
```

Please correct this everywhere
