From: "Vladimir Fetisov" <vladimir.fetisov@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcp: fix darwin build
Date: Sat, 28 Jun 2025 10:51:37 +0000
Message-ID: <420738.patch.c64aac53ff72@nixpkgs.nixlore.dev>
In-Reply-To: <420738@nixpkgs.nixlore.dev>
References: <420738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420738/commits/c64aac53ff72a9384fcadd758a1673cfd7ce36ee
X-GitHub-Login: 3timeslazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 6870acb17abe..0b9f925e2312 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -4,6 +4,7 @@
   lib,
   acl,
   nix-update-script,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-9cNu0cgoo0/41daJwy/uWIXa2wFhYkcPhJfA/69DVx0=";
 
-  checkInputs = [ acl ];
+  checkInputs = lib.optional stdenv.hostPlatform.isLinux acl;
 
   # disable tests depending on special filesystem features
   checkNoDefaultFeatures = true;
@@ -32,6 +33,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "test_no_xattr"
     "test_no_perms"
   ];
+  checkFlags = lib.optional stdenv.hostPlatform.isDarwin [
+    # These tests fail on Darwin with "Socket copy not supported by this OS"
+    "--skip=test_sockets_dir::test_with_parallel_file_driver"
+    "--skip=test_socket_file::test_with_parallel_file_driver"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
