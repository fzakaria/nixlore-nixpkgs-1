From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: re-enable lld on Darwin
Date: Mon, 24 Feb 2025 18:44:47 +0000
Message-ID: <384832.patch.4f677c6644a2@nixpkgs.nixlore.dev>
In-Reply-To: <384832@nixpkgs.nixlore.dev>
References: <384832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384832/commits/4f677c6644a263ef666d4c15624897038a6dff04
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lld is no longer broken in nix, and it results in a nice build time improvement
---
 pkgs/by-name/de/deno/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index a4a68599c28f..9b08d9197ad1 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -12,6 +12,7 @@
   },
   libffi,
   sqlite,
+  lld,
 }:
 
 let
@@ -32,10 +33,6 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-t44Q4yBdcYAk6jkRrzAHXBsJTsRTHAD95Wyxd3waaHc=";
 
   postPatch = ''
-    # upstream uses lld on aarch64-darwin for faster builds
-    # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
-    substituteInPlace .cargo/config.toml --replace-fail "-fuse-ld=lld " ""
-
     # Use patched nixpkgs libffi in order to fix https://github.com/libffi/libffi/pull/857
     substituteInPlace ext/ffi/Cargo.toml --replace-fail "libffi = \"=3.2.0\"" "libffi = { version = \"3.2.0\", features = [\"system\"] }"
   '';
@@ -43,6 +40,7 @@ rustPlatform.buildRustPackage rec {
   # uses zlib-ng but can't dynamically link yet
   # https://github.com/rust-lang/libz-sys/issues/158
   nativeBuildInputs = [
+    lld
     rustPlatform.bindgenHook
     # required by libz-ng-sys crate
     cmake
