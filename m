From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] swc: 0.91.369 -> 0.91.495
Date: Sat, 01 Feb 2025 08:21:00 +0000
Message-ID: <378470.patch.b3dc4e76837b@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/b3dc4e76837b7011ce03a32cf120000ca3b5f74e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swc/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sw/swc/package.nix b/pkgs/by-name/sw/swc/package.nix
index ae2a069a9bd3..3c23293878dc 100644
--- a/pkgs/by-name/sw/swc/package.nix
+++ b/pkgs/by-name/sw/swc/package.nix
@@ -6,28 +6,26 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swc";
-  version = "0.91.369";
-
-  env = {
-    # swc depends on nightly features
-    RUSTC_BOOTSTRAP = 1;
-  };
+  version = "0.91.495";
 
   src = fetchCrate {
     pname = "swc_cli";
     inherit version;
-    hash = "sha256-6n6zHMV87h1kmjzEmdE86/toHI99q2HO1EEGHUE9sg8=";
+    hash = "sha256-th+VLeKdTqyAjyRer0GeGLprBX0XhYTd9F7kwBDrzLo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-YuqoT5vGuUZfTenSgPPrC/7bTC0syiiiMYF/y0szG4Q=";
+  cargoHash = "sha256-mIFZ9F0XS16OGSQlzu7H2wQZN4YUEKJlK+KHmkrc12w=";
+
+  # swc depends on nightly features
+  env.RUSTC_BOOTSTRAP = 1;
 
-  meta = with lib; {
+  meta = {
     description = "Rust-based platform for the Web";
     mainProgram = "swc";
     homepage = "https://github.com/swc-project/swc";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       dit7ya
       kashw2
     ];
