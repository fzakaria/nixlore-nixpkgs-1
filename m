From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "emptyDirectory: use `builtins.path` rather than `runCommand`"
Date: Tue, 31 Dec 2024 14:09:29 +0000
Message-ID: <369679.patch.a3ac935cd336@nixpkgs.nixlore.dev>
In-Reply-To: <369679@nixpkgs.nixlore.dev>
References: <369679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369679/commits/a3ac935cd336d91b2ef14a79335f33f278cd8640
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 56960b2f182f8cd453bac34e5f023e817996dd1f.
---
 pkgs/build-support/trivial-builders/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 0467b55dac9f..0bc2bc07674a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -894,9 +894,11 @@ rec {
 
   # TODO: move docs to Nixpkgs manual
   /* An immutable empty directory in the store. */
-  emptyDirectory = builtins.path {
-    name = "empty-directory";
-    path = /var/empty;
-    sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
-  };
+  emptyDirectory = runCommand "empty-directory"
+    {
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+      outputHash = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+      preferLocalBuild = true;
+    } "mkdir $out";
 }
