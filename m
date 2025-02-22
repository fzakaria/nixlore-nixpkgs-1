From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildRustPackage: simplify the cargoDeps specification
Date: Sat, 22 Feb 2025 21:08:22 +0000
Message-ID: <384345.patch.89c72ca6a20b@nixpkgs.nixlore.dev>
In-Reply-To: <384345@nixpkgs.nixlore.dev>
References: <384345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384345/commits/89c72ca6a20bde0b6acaebaa323eee7f1eb0ea14
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 421b69fb3488..5d8d0ecc6935 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -72,9 +72,11 @@ lib.extendMkDerivation {
       ...
     }@args:
 
-    let
-
-      cargoDeps' =
+    lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
+      RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
+    }
+    // {
+      cargoDeps =
         if cargoVendorDir != null then
           null
         else if cargoDeps != null then
@@ -125,12 +127,6 @@ lib.extendMkDerivation {
             }
             // depsExtraArgs
           );
-    in
-    lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
-      RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
-    }
-    // {
-      cargoDeps = cargoDeps';
       inherit buildAndTestSubdir;
 
       cargoBuildType = buildType;
