From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Bump
Date: Thu, 14 Dec 2023 22:12:01 +0000
Message-ID: <274313.patch.1480b3f96c50@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/1480b3f96c50945b297e80ce704ef18f8e2a0636
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index f812878be135..6910c5106dd3 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -46,11 +46,13 @@ gccStdenv.mkDerivation {
       -e "s|^REV_NO = .*$|REV_NO = ${versionInfo.rev}|" \
       -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
 
-    # Remove hardcoded compiler for darwin
+    # Force darwin to use gcc
     sed -i SimulIDE.pro \
-      -e "/QMAKE_CC = .*$/d" \
-      -e "/QMAKE_CXX = .*$/d" \
-      -e "/QMAKE_LINK = .*$/d"
+      -e "s|QMAKE_CC = .*$|QMAKE_CC = ${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc|" \
+      -e "s|QMAKE_CXX = .*$|QMAKE_CXX = ${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++|" \
+      -e "s|QMAKE_LINK = .*$|QMAKE_LINK = ${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++|"
+
+    cat SimulIDE.pro
   '';
 
   preConfigure = ''
