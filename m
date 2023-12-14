From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Bump
Date: Thu, 14 Dec 2023 22:12:02 +0000
Message-ID: <274313.patch.d9caa5ce138b@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/d9caa5ce138bb0f06713b9e7f60c2a1b318bf01e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 6910c5106dd3..0437646c5bfe 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -52,9 +52,25 @@ gccStdenv.mkDerivation {
       -e "s|QMAKE_CXX = .*$|QMAKE_CXX = ${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++|" \
       -e "s|QMAKE_LINK = .*$|QMAKE_LINK = ${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++|"
 
+    export CC=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc \
+           CXX=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++ \
+           LINK=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++ \
+           CPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp \
+           CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp \
+           LD=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}ld
+
     cat SimulIDE.pro
   '';
 
+  makeFlags = [
+    "CC=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc"
+    "CXX=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
+    "LINK=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}g++"
+    "CPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
+    "CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp"
+    "LD=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}ld"
+  ];
+
   preConfigure = ''
     cd build_XX
   '';
