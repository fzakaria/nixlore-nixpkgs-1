From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ubports-click: Add passthru.updateScript
Date: Tue, 24 Dec 2024 10:30:10 +0000
Message-ID: <367871.patch.774cfbe7067b@nixpkgs.nixlore.dev>
In-Reply-To: <367871@nixpkgs.nixlore.dev>
References: <367871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367871/commits/774cfbe7067b15e906c5d6d4221deb7fb9dc34ec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Untested on this machine, runs OOM when I attempt to run update.nix)
---
 pkgs/development/tools/click/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
index a607870cf4bb..c722dcfe7266 100644
--- a/pkgs/development/tools/click/default.nix
+++ b/pkgs/development/tools/click/default.nix
@@ -2,6 +2,7 @@
   buildPythonApplication,
   fetchFromGitLab,
   fetchpatch,
+  gitUpdater,
   lib,
   stdenv,
   testers,
@@ -150,8 +151,11 @@ buildPythonApplication rec {
     )
   '';
 
-  passthru.tests.pkg-config = testers.hasPkgConfigModules {
-    package = ubports-click;
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = ubports-click;
+    };
+    updateScript = gitUpdater { };
   };
 
   meta = {
