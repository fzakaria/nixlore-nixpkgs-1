From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] termscp: enable tests
Date: Tue, 12 Nov 2024 20:05:19 +0000
Message-ID: <355503.patch.3bc498fc4135@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/3bc498fc4135bf62af97b77dfc14468aa6e89445
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/termscp/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index 02dcb1e9ee18..d48c284109de 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -54,8 +54,13 @@ rustPlatform.buildRustPackage rec {
     ]
   );
 
-  # Requires network access
-  doCheck = false;
+  checkFeatures = [ "isolated-tests" ];
+  checkFlags = [
+    # requires networking
+    "--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir"
+    "--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir"
+    "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
