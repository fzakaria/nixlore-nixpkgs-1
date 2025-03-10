From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jujutsu: Fix test failure in sandbox
Date: Mon, 10 Mar 2025 02:40:32 +0000
Message-ID: <388595.patch.bc51074df92f@nixpkgs.nixlore.dev>
In-Reply-To: <388595@nixpkgs.nixlore.dev>
References: <388595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388595/commits/bc51074df92f2965606e1a794a0b3deb18bf8fc8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 10f08174a88c..97f187da4d2c 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -84,6 +84,12 @@ rustPlatform.buildRustPackage {
     "jj-cli"
   ];
 
+  checkFlags = [
+    # Does not work in the sandbox
+    "--skip"
+    "test_git::test_push_bookmarks_deletion::use_git2_for_remote_calls"
+  ];
+
   env = {
     # Disable vendored libraries.
     ZSTD_SYS_USE_PKG_CONFIG = "1";
@@ -125,6 +131,7 @@ rustPlatform.buildRustPackage {
       thoughtpolice
       emily
       bbigras
+      RossSmyth
     ];
     mainProgram = "jj";
   };
