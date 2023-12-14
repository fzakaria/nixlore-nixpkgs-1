From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Bump
Date: Thu, 14 Dec 2023 22:12:05 +0000
Message-ID: <274313.patch.470cbab864f6@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/470cbab864f6f6b22f90c3a87c59f31089d55f10
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index ba8a01208fd6..c50c91770570 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -65,6 +65,10 @@ gccStdenv.mkDerivation {
     $CPP || true
     $LD || true
 
+    export QMAKE_CC=$CC
+    export QMAKE_CXX=$CXX
+    export QMAKE_LINK=$LINK
+
     cat SimulIDE.pro
   '';
 
@@ -75,6 +79,9 @@ gccStdenv.mkDerivation {
     "CPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
     "CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
     "LD=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}ld"
+    "QMAKE_CC=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc"
+    "QMAKE_CXX=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
+    "QMAKE_LINK=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
   ];
 
   preConfigure = ''
