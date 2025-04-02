From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Wed, 02 Apr 2025 08:48:24 +0000
Message-ID: <395109.rc2024378340@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2024378340
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -5,19 +5,29 @@
> [...]
> +  cargoLock = {
> +    # upstream no longer includes the lockfile
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';

We no longer need to specify the `Cargo.lock` file so we can delete it, but we still need to do a few things:

1. Patch the package's lockfile using `cargoPatches` with the registry and checksum of the `cnsprcy` dependency since it doesn't include it by default. This is what the patch file should contain:
```diff
---
 Cargo.lock | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Cargo.lock b/Cargo.lock
index d38ea61..cdb8976 100644
--- a/Cargo.lock
+++ b/Cargo.lock
@@ -294,6 +294,8 @@ dependencies = [
 [[package]]
 name = "cnsprcy"
 version = "0.3.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e59038606a0721f7fdc920c57ae4b859ee748f13aa2e97dbff52ccd01a5cfe0c"
 dependencies = [
  "bincode",
  "chacha20poly1305",
--
2.47.2
```
2. Change the `sourceRoot` to the directory that contains `Cargo.toml` and `Cargo.lock`

```suggestion
  cargoPatches = [
    # missing upstream
    ./0001-add-cnsprcy-registry-source-and-checksum.patch
  ];

  sourceRoot = "${finalAttrs.src.name}/v${finalAttrs.version}";

  useFetchCargoVendor = true;
  cargoHash = "sha256-TW4hvLBVDIZmCbX4Dw+Gg9km0CSu6MPfpXzx/OiZ4xw=";
```
