From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildRustPackage: avoid global assertions
Date: Wed, 19 Mar 2025 23:02:30 +0000
Message-ID: <391398.patch.310c76e2069d@nixpkgs.nixlore.dev>
In-Reply-To: <391398@nixpkgs.nixlore.dev>
References: <391398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391398/commits/310c76e2069d9e1de9f64e5fa1b8070578b43c89
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move assertions down to the corresponding attribute value.

Avoid adding assertions to the whole argument set.

(cherry picked from commit 016ba92a432222dbbaa249720373d1c4386d4523)
---
 pkgs/build-support/rust/build-rust-package/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 191aa5e6e0bd..dc5563643c4a 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -61,12 +61,6 @@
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
@@ -76,6 +70,8 @@ let
       cargoDeps
     else if cargoLock != null then
       importCargoLock cargoLock
+    else if (args.cargoHash or null == null) && (args.cargoSha256 or null == null) then
+      throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set"
     else if useFetchCargoVendor then
       fetchCargoVendor (
         {
