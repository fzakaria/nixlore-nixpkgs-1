From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mmex: unvendor
Date: Sun, 05 Jan 2025 19:40:40 +0000
Message-ID: <371231.patch.405a6a53c511@nixpkgs.nixlore.dev>
In-Reply-To: <371231@nixpkgs.nixlore.dev>
References: <371231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371231/commits/405a6a53c511b6798af9dc61ad0bf2303b26000e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmex/package.nix | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index c45500832f64..a5eb63ddc001 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -15,7 +15,8 @@
   sqlite,
   wxGTK32,
   gtk3,
-  darwin,
+  lua,
+  wxsqlite3,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,9 +40,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) ''
-    substituteInPlace 3rd/CMakeLists.txt \
-      --replace "-msse4.2 -maes" ""
+  postPatch = ''
+    substituteInPlace src/dbwrapper.cpp src/model/Model_Report.cpp \
+      --replace-fail "sqlite3mc_amalgamation.h" "sqlite3.h"
   '';
 
   nativeBuildInputs =
@@ -59,19 +60,21 @@ stdenv.mkDerivation rec {
       lsb-release
     ];
 
-  buildInputs =
-    [
-      curl
-      sqlite
-      wxGTK32
-      gtk3
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.libobjc
-    ];
+  buildInputs = [
+    curl
+    sqlite
+    wxGTK32
+    gtk3
+    lua
+    wxsqlite3
+  ];
 
   strictDeps = true;
 
+  cmakeFlags = [
+    "-DWXSQLITE3_HAVE_CODEC=1"
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isClang [
       "-Wno-deprecated-copy"
