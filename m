From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] barman: add update script
Date: Sun, 29 Jun 2025 12:11:26 +0000
Message-ID: <420968.patch.a15a4ab751bd@nixpkgs.nixlore.dev>
In-Reply-To: <420968@nixpkgs.nixlore.dev>
References: <420968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420968/commits/a15a4ab751bdf2e9cddca28f359dcc223521bf9f
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fe12ac61bddad80916c555293c0f591be78f81d)
---
 pkgs/by-name/ba/barman/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 0883a8a0b7df..b2d1aab44320 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python3Packages,
   versionCheckHook,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -59,6 +60,15 @@ python3Packages.buildPythonApplication rec {
       "test_get_file_mode"
     ];
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^release/(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
   meta = {
     description = "Backup and Recovery Manager for PostgreSQL";
     homepage = "https://www.pgbarman.org/";
