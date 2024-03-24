From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] r10k: add passthru.tests.version
Date: Sun, 24 Mar 2024 15:02:58 +0000
Message-ID: <298650.patch.bc833bf0250e@nixpkgs.nixlore.dev>
In-Reply-To: <298650@nixpkgs.nixlore.dev>
References: <298650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298650/commits/bc833bf0250e61ee702deac1750e68aaf3630e62
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/r10k/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/r10k/default.nix b/pkgs/tools/system/r10k/default.nix
index 9b117c376b0f..ab38363ab596 100644
--- a/pkgs/tools/system/r10k/default.nix
+++ b/pkgs/tools/system/r10k/default.nix
@@ -6,6 +6,8 @@
   gzip,
   lib,
   makeWrapper,
+  r10k,
+  testers,
 }:
 
 bundlerApp {
@@ -25,7 +27,14 @@ bundlerApp {
     }
   '';
 
-  passthru.updateScript = bundlerUpdateScript "r10k";
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "${lib.getExe r10k} version";
+      package = r10k;
+      version = (import ./gemset.nix).r10k.version;
+    };
+    updateScript = bundlerUpdateScript "r10k";
+  };
 
   meta = {
     description = "Puppet environment and module deployment";
