From: "dandedotdev" <dandedotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yew-fmt: 0.5.5 -> 0.6
Date: Wed, 19 Mar 2025 03:34:51 +0000
Message-ID: <390947.rc2002351575@nixpkgs.nixlore.dev>
In-Reply-To: <390947.rc2001535013@nixpkgs.nixlore.dev>
References: <390947@nixpkgs.nixlore.dev> <390947.rc2001535013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390947#discussion_r2002351575
X-GitHub-Login: dandedotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -2,22 +2,26 @@
>    lib,
>    rustfmt,
>    rustPlatform,
> +  rust-bin,

Thank you for your quick review. I'll improve my PR later.

The Rust version of `rustPlatform` is not new enough.

I tried to print out the logs with:
```nix
preBuild = ''
    echo "Rustc version in build environment:"
    rustc --version
    echo "Cargo version in build environment:"
    cargo --version
'';
```
And the output is:
```shell
Rustc version in build environment:
rustc 1.82.0 (f6e511eec 2024-10-15) (built from a source tarball)
Cargo version in build environment:
cargo 1.82.0 (8f40fc59f 2024-08-21)
```
In the version, `Option::<T>::expect` is not yet stable as a `const fn` . Hence, the package building fails.

I tried to use the latest stable `rustc` and `cargo` to build this package, but I met some limitations of `callPackage` and made CI fails.
