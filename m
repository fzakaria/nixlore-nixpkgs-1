From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noseyparker: fix cross, modernize
Date: Sat, 05 Jul 2025 20:38:16 +0000
Message-ID: <422064.rc2187691891@nixpkgs.nixlore.dev>
In-Reply-To: <422064.rc2187346915@nixpkgs.nixlore.dev>
References: <422064@nixpkgs.nixlore.dev> <422064.rc2187346915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422064#discussion_r2187691891
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
> @@ -44,13 +45,20 @@ rustPlatform.buildRustPackage rec {
>      cmake
>      pkg-config
>    ];
> +
> +  depsBuildBuild = [
> +    # Fix error: failed to run custom build command for `vectorscan-rs-sys v0.0.5`
> +    # Failed to get C++ compiler version: Os { code: 2, kind: NotFound, message: "No such file or directory" }
> +    buildPackages.stdenv.cc

As far as I can tell [it wants to run the literal `c++` command during the build to get some information](https://github.com/bradlarsen/vectorscan-rs/blob/5ce58c15df5bf31cb22d01c97b8487997bee2ce8/vectorscan-rs-sys/build.rs#L25-L43), so if there is a better way to get that sorted I'll use that.

Edit: without adding this I don't see any executable c++ compiler on the PATH:

```
/nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/bin:
/nix/store/wwdx1iyb5kfx4xnd8n0h3a4mp0kb26xv-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin:
/nix/store/27b5ss8bq0vb9szhgn558czr5smqq831-auditable-aarch64-unknown-linux-gnu-cargo-1.87.0/bin:
/nix/store/iwn2gygjcn5x8fiw9yy185whqfr2qvni-aarch64-unknown-linux-gnu-rustc-wrapper-1.87.0/bin:
/nix/store/h8c622ryajszymvgi5nw8nyw1vqdf9y4-aarch64-unknown-linux-gnu-cargo-1.87.0/bin:
/nix/store/1c8sm86wj45vwkb3ww2b870h9i9wna6r-patchelf-0.15.0/bin:
/nix/store/i3zs0v66zh93nqckg51p1g7rhs74myk5-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin:
/nix/store/4v5mm9x8070kmj214pbbfnb3d3d4zqkg-aarch64-unknown-linux-gnu-gcc-14.3.0/bin:
/nix/store/8yhwipcia854h2kp0hfhinngf41vkq53-glibc-aarch64-unknown-linux-gnu-2.40-66-bin/bin:
/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin:
/nix/store/5381gjljf234jq66c4lmchq8c07fjbw2-aarch64-unknown-linux-gnu-binutils-wrapper-2.44/bin:
/nix/store/jb5wj40kw6sfyfl9i1ilc3q44jcmy2vw-aarch64-unknown-linux-gnu-binutils-2.44/bin:
/nix/store/psy9v2asypgl9ylg8cnzkixc7fv0snj0-coreutils-9.7/bin:
/nix/store/c14zwgl8hf1wm0izij2i16xvk8ak70cy-findutils-4.10.0/bin:
/nix/store/ibx4jfwlhjg4g0s6rrxrpaxa3ka8ns4m-diffutils-3.12/bin:
/nix/store/pr318zsl44jdwpk9wk0sdrn19b6in7ah-gnused-4.9/bin:
/nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin:
/nix/store/nv3y7zb1cwz1h9qy7nwz0s54j8dl1kqj-gawk-5.3.2/bin:
/nix/store/lp82dcnrzljyix6yigwzrlpr1smvpmb0-gnutar-1.35/bin:
/nix/store/6ag5dhk7sma61p6vl0kazfmpbrq08nqh-gzip-1.14/bin:
/nix/store/ykdv4id6893gmkqwdmbimq237c1xqvq7-bzip2-1.0.8-bin/bin:
/nix/store/6bwp1y45zlyvpr4ja2sk1yi9v5mrs94x-gnumake-4.4.1/bin:
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin:
/nix/store/c9xmgszbf6i4dfq9r953khk9d7fdqigw-patch-2.8/bin:
/nix/store/ikfwx7kbwz9zr7fziiac7f57jgbh3bnv-xz-5.8.1-bin/bin:
/nix/store/3pdmbqy86wsbjdazxv1n3vrmj60vn0ri-file-5.45/bin
```
