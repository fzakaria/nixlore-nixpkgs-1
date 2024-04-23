From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] mlterm: add testVersion
Date: Tue, 23 Apr 2024 15:12:55 +0000
Message-ID: <306307.patch.7357939ca194@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/7357939ca19439f421177d4faa444f202a3f065f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 28f027401bd7..0b04e70bec97 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -5,6 +5,7 @@
 , autoconf
 , makeDesktopItem
 , nixosTests
+, testers
 , vte
 , harfbuzz # can be replaced with libotf
 , fribidi
@@ -204,7 +205,13 @@ in stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
-    tests.test = nixosTests.terminal-emulators.mlterm;
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        exitCode = 1; # it exit(1)s for some reason
+      };
+      test = nixosTests.terminal-emulators.mlterm;
+    };
     inherit
       enableTypeEngines
       enableTools
