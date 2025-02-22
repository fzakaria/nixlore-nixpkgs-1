From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildRustPackage: remove dead codes
Date: Sat, 22 Feb 2025 21:08:20 +0000
Message-ID: <384345.patch.ef987dba19b8@nixpkgs.nixlore.dev>
In-Reply-To: <384345@nixpkgs.nixlore.dev>
References: <384345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384345/commits/ef987dba19b88e589718eb99c78a5e59e4e85967
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b98fb69b40d9..a3f0845eae5e 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -4,7 +4,6 @@
   fetchCargoTarball,
   fetchCargoVendor,
   stdenv,
-  callPackage,
   cargoBuildHook,
   cargoCheckHook,
   cargoInstallHook,
@@ -127,9 +126,6 @@ lib.extendMkDerivation {
             }
             // depsExtraArgs
           );
-
-      target = stdenv.hostPlatform.rust.rustcTargetSpec;
-      targetIsJSON = lib.hasSuffix ".json" target;
     in
     lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
       RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
