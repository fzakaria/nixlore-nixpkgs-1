From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sydbox: 3.28.3 -> 3.29.4
Date: Wed, 04 Dec 2024 03:53:04 +0000
Message-ID: <361642.patch.b99d25476da5@nixpkgs.nixlore.dev>
In-Reply-To: <361642@nixpkgs.nixlore.dev>
References: <361642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361642/commits/b99d25476da519644a277d3315f8852dede83451
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 6aa9f47e7699..295ce2418810 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sydbox";
-  version = "3.28.3";
+  version = "3.29.4";
 
   outputs = [
     "out"
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage rec {
     owner = "Sydbox";
     repo = "sydbox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9IegNFkOWYt+jdpN0rk4S/qyD/NSPaSqmFnMmCl/3Tk=";
+    hash = "sha256-k7qh375SuonybwgECI9Bl898FFigVxJ4L174AUDxntk=";
   };
 
-  cargoHash = "sha256-6/D//mkPDRW01SCLmQGWwFCClZ84aJUPhleWGVCJaKM=";
+  cargoHash = "sha256-iupVEo7ZEcKfPw3MbZoQqwWw9lKAbcFKeiLy+1DwXHU=";
 
   nativeBuildInputs = [
     mandoc
@@ -45,15 +45,17 @@ rustPlatform.buildRustPackage rec {
     "--skip=fs::tests::test_relative_symlink_resolution"
     # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
     "--skip=proc::tests::test_proc_set_at_secure_test_32bit_dynamic"
+    # Flakey. May only fail on OfBorg/Hydra
+    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
+    "proc::tests::test_proc_set_at_secure_test_32bit_static"
+    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
+    "--skip=proc::tests::test_proc_set_at_secure_test_32bit_static_pie"
     # /bin/false: Os { code: 2, kind: NotFound, message: "No such file or directory" }
     "--skip=syd_test"
 
-    # Endlessly stall. Maybe a sandbox issue?
+    # Endlessly stall or use "invalid arguments". Maybe a sandbox issue?
     "--skip=caps"
-    "--skip=landlock::compat::Compatible::set_compatibility"
-    "--skip=landlock::fs::PathBeneath"
-    "--skip=landlock::fs::PathFd"
-    "--skip=landlock::fs::path_beneath_rules"
+    "--skip=landlock"
     "--skip=proc::proc_cmdline"
     "--skip=proc::proc_comm"
   ];
