From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildRustPackage: avoid global assertions
Date: Sun, 16 Feb 2025 12:30:44 +0000
Message-ID: <382550.patch.016ba92a4322@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550/commits/016ba92a432222dbbaa249720373d1c4386d4523
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move assertions down to the corresponding attribute value.

Avoid adding assertions to the whole argument set.
---
 pkgs/build-support/rust/build-rust-package/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index cd7faf84fb5d..d79f669f4914 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -62,12 +62,6 @@
   ...
 }@args:
 
-assert
-  cargoVendorDir == null && cargoDeps == null && cargoLock == null
-  ->
-    !(args ? cargoSha256 && args.cargoSha256 != null) && !(args ? cargoHash && args.cargoHash != null)
-  -> throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set";
-
 let
 
   cargoDeps' =
@@ -77,6 +71,8 @@ let
       cargoDeps
     else if cargoLock != null then
       importCargoLock cargoLock
+    else if (args.cargoHash or null == null) && (args.cargoSha256 or null == null) then
+      throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set"
     else if useFetchCargoVendor then
       fetchCargoVendor (
         {
