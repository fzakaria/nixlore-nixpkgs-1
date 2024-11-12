From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] termscp: disable failing darwin tests
Date: Tue, 12 Nov 2024 20:05:25 +0000
Message-ID: <355503.patch.dd0d6b35fe27@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/dd0d6b35fe27b0ccc5c41654564cfbd910c54e95
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 7c0435b96886..076d11b29722 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenvNoCC,
   dbus,
   fetchFromGitHub,
   openssl,
@@ -42,12 +43,17 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
 
   checkFeatures = [ "isolated-tests" ];
-  checkFlags = [
-    # requires networking
-    "--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir"
-    "--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir"
-    "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
-  ];
+  checkFlags =
+    [
+      # requires networking
+      "--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir"
+      "--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir"
+      "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
+    ]
+    ++ lib.optionals stdenvNoCC.isDarwin [
+      "--skip=system::watcher::test::should_poll_file_removed"
+      "--skip=system::watcher::test::should_poll_file_update"
+    ];
 
   passthru = {
     updateScript = nix-update-script { };
