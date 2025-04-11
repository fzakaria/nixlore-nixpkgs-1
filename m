From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cargo-geiger: fix some tests
Date: Fri, 11 Apr 2025 09:27:38 +0000
Message-ID: <397897.patch.ff773dccc37e@nixpkgs.nixlore.dev>
In-Reply-To: <397897@nixpkgs.nixlore.dev>
References: <397897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397897/commits/ff773dccc37eeaf6c4b36f5a60cb7de197e7a1ed
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 4adfd0a0c3c5..efdc49e8fbfa 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -41,22 +41,24 @@ rustPlatform.buildRustPackage rec {
     # curl-sys wants to run curl-config on darwin
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl.dev ];
 
-  # skip tests with networking or other failures
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   checkFlags = [
-    "--skip serialize_test1_quick_report"
+    # panics
     "--skip serialize_test2_quick_report"
     "--skip serialize_test3_quick_report"
-    "--skip serialize_test4_quick_report"
     "--skip serialize_test6_quick_report"
-    "--skip serialize_test7_quick_report"
-    "--skip serialize_test1_report"
     "--skip serialize_test2_report"
     "--skip serialize_test3_report"
-    "--skip serialize_test4_report"
     "--skip serialize_test6_report"
-    "--skip serialize_test7_report"
-    # multiple test cases that time-out or cause memory leaks
-    "--skip test_package"
+    # requires networking
+    "--skip test_package::case_2"
+    "--skip test_package::case_3"
+    "--skip test_package::case_6"
+    "--skip test_package::case_9"
+    # panics, snapshot assertions fails
     "--skip test_package_update_readme::case_2"
     "--skip test_package_update_readme::case_3"
     "--skip test_package_update_readme::case_5"
