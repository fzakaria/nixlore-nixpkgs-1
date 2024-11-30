From: =?utf-8?q?Gy=C3=B6rgy_Kurucz?= <me@kuruczgy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsb-release: rewrite with `replaceVars`, and use `@runtimeShell@`
Date: Sat, 30 Nov 2024 22:18:18 +0000
Message-ID: <360576.patch.d1589acd8a87@nixpkgs.nixlore.dev>
In-Reply-To: <360576@nixpkgs.nixlore.dev>
References: <360576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360576/commits/d1589acd8a8765e498f43f0e027d4a9e2057b472
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsb-release/lsb_release.sh |  2 +-
 pkgs/by-name/ls/lsb-release/package.nix    | 44 ++++++++++++----------
 2 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ls/lsb-release/lsb_release.sh b/pkgs/by-name/ls/lsb-release/lsb_release.sh
index ae524181e88a..2031efc8b654 100644
--- a/pkgs/by-name/ls/lsb-release/lsb_release.sh
+++ b/pkgs/by-name/ls/lsb-release/lsb_release.sh
@@ -1,4 +1,4 @@
-#! @shell@
+#! @runtimeShell@
 
 set -o errexit
 set -o nounset
diff --git a/pkgs/by-name/ls/lsb-release/package.nix b/pkgs/by-name/ls/lsb-release/package.nix
index f79c6527539a..6973d50e99aa 100644
--- a/pkgs/by-name/ls/lsb-release/package.nix
+++ b/pkgs/by-name/ls/lsb-release/package.nix
@@ -1,22 +1,26 @@
-{ substituteAll, lib
-, coreutils, getopt
+{
+  replaceVars,
+  runCommand,
+  lib,
+  runtimeShell,
+  coreutils,
+  getopt,
 }:
 
-substituteAll {
-  name = "lsb_release";
-
-  src = ./lsb_release.sh;
-
-  dir = "bin";
-  isExecutable = true;
-
-  inherit coreutils getopt;
-
-  meta = with lib; {
-    description = "Prints certain LSB (Linux Standard Base) and Distribution information";
-    mainProgram = "lsb_release";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [ primeos ];
-    platforms = platforms.linux;
-  };
-}
+runCommand "lsb_release"
+  {
+    meta = with lib; {
+      description = "Prints certain LSB (Linux Standard Base) and Distribution information";
+      mainProgram = "lsb_release";
+      license = [ licenses.mit ];
+      maintainers = with maintainers; [ primeos ];
+      platforms = platforms.linux;
+    };
+  }
+  ''
+    install -Dm 555 ${
+      replaceVars ./lsb_release.sh {
+        inherit runtimeShell coreutils getopt;
+      }
+    } $out/bin/lsb_release
+  ''
