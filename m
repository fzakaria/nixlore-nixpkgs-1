From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.10 -> 2.2.1
Date: Fri, 21 Feb 2025 20:11:34 +0000
Message-ID: <383596.c2675451942@nixpkgs.nixlore.dev>
In-Reply-To: <383596@nixpkgs.nixlore.dev>
References: <383596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383596#issuecomment-2675451942
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the update script fix @MisileLab. Instead of the manual `libclang` tweak, it's much easier (and probably more correct) to use `bindgenHook`:

```diff
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 7cfd9bffbd2c..3e93ec7e516b 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  libclang,
   callPackage,
   fetchFromGitHub,
   rustPlatform,
@@ -32,6 +31,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-t44Q4yBdcYAk6jkRrzAHXBsJTsRTHAD95Wyxd3waaHc=";
 
   postPatch = ''
     # upstream uses lld on aarch64-darwin for faster builds
     # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
@@ -44,6 +47,7 @@ rustPlatform.buildRustPackage rec {
   # uses zlib-ng but can't dynamically link yet
   # https://github.com/rust-lang/libz-sys/issues/158
   nativeBuildInputs = [
+    rustPlatform.bindgenHook
     # required by libz-ng-sys crate
     cmake
     # required by deno_kv crate
@@ -66,8 +70,6 @@ rustPlatform.buildRustPackage rec {
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
   env.RUSTY_V8_ARCHIVE = librusty_v8;
-  # libsqlite3-sys crate needs this for build
-  env.LIBCLANG_PATH = "${libclang.lib}/lib";
 
   # Tests have some inconsistencies between runs with output integration tests
   # Skipping until resolved
```

This builds for both `aarch64-darwin` and `aarch64-linux` for me.
