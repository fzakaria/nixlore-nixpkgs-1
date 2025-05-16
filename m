From: "Ada Alakbarova" <ada.alakbarova@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-public-api: add `rustup` to `buildInputs`
Date: Fri, 16 May 2025 09:40:32 +0000
Message-ID: <407570.patch.81f52b201ffe@nixpkgs.nixlore.dev>
In-Reply-To: <407570@nixpkgs.nixlore.dev>
References: <407570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407570/commits/81f52b201ffeeeb5439518a6d0f6f93126236f33
X-GitHub-Login: ada4a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-public-api` calls `cargo rustdoc` as part of its
functionality.[^1]

If the crate specifies a custom Rust toolchain, `cargo-public-api` runs
the command with the toolchain specified[^2]:
```
rustup run <toolchain> cargo rustdoc
```
which requires having rustup on PATH

[^1]: https://github.com/cargo-public-api/cargo-public-api/blob/f40c5675434c5d88d59e4f54fd4d12ebd7695d35/rustdoc-json/src/builder.rs#L75
[^2]: https://github.com/cargo-public-api/cargo-public-api/blob/f40c5675434c5d88d59e4f54fd4d12ebd7695d35/rustdoc-json/src/builder.rs#L96-L104
---
 pkgs/by-name/ca/cargo-public-api/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-public-api/package.nix b/pkgs/by-name/ca/cargo-public-api/package.nix
index 204189edcb52..5d7cbf48cc58 100644
--- a/pkgs/by-name/ca/cargo-public-api/package.nix
+++ b/pkgs/by-name/ca/cargo-public-api/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   curl,
   openssl,
+  rustup,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     curl
     openssl
+    rustup # required when a crate specifies a custom rust toolchain
   ];
 
   # Tests fail
