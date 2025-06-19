From: "Yang, Bo" <pop.atry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ld-audit-search-mod: address review comments
Date: Thu, 19 Jun 2025 19:48:03 +0000
Message-ID: <418244.patch.7ee186359f28@nixpkgs.nixlore.dev>
In-Reply-To: <418244@nixpkgs.nixlore.dev>
References: <418244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418244/commits/7ee186359f28dc1a5d98eabd070630366d467cc4
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ++++++
 pkgs/by-name/ld/ld-audit-search-mod/package.nix | 6 +++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 459af64996ca..a6ba5daef94f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5944,6 +5944,12 @@
     githubId = 58050402;
     name = "Jost Alemann";
   };
+  DDoSolitary = {
+    email = "DDoSolitary@gmail.com";
+    github = "DDoSolitary";
+    githubId = 25856103;
+    name = "DDoSolitary";
+  };
   dduan = {
     email = "daniel@duan.ca";
     github = "dduan";
diff --git a/pkgs/by-name/ld/ld-audit-search-mod/package.nix b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
index e656dc173dbd..6ad048662edb 100644
--- a/pkgs/by-name/ld/ld-audit-search-mod/package.nix
+++ b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0-unstable-2025-06-19";
 
   src = fetchFromGitHub {
-    repo = finalAttrs.pname;
+    repo = "ld-audit-search-mod";
     owner = "DDoSolitary";
     rev = "261f475f154d0f1f0766d6756af9c714eeeb14ea";
     hash = "sha256-c6ub+m4ihIE3gh6yHtLfJIVqm12C46wThrBCqp8SOLE=";
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src.meta) homepage;
     description = "Audit module that modifies ld.so library search behavior";
     license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.atry
+      lib.maintainers.DDoSolitary
+    ];
     platforms = lib.platforms.linux;
   };
 })
