From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencascade-occt: add withRapidJSON option
Date: Tue, 18 Mar 2025 11:01:13 +0000
Message-ID: <390929.patch.58508ea74ed5@nixpkgs.nixlore.dev>
In-Reply-To: <390929@nixpkgs.nixlore.dev>
References: <390929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390929/commits/58508ea74ed5afd1a552a2ba8affd0f4b510c43d
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix | 27 +++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 85ee2f4d1683..b2f78652d1a0 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -13,6 +13,8 @@
   libXmu,
   libXi,
   darwin,
+  rapidjson,
+  withRapidJSON ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,15 +42,22 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
-  buildInputs = [
-    tcl
-    tk
-    libGL
-    libGLU
-    libXext
-    libXmu
-    libXi
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Cocoa;
+  buildInputs =
+    [
+      tcl
+      tk
+      libGL
+      libGLU
+      libXext
+      libXmu
+      libXi
+    ]
+    ++ lib.optional withRapidJSON rapidjson
+    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Cocoa;
+
+  cmakeFlags = lib.optional withRapidJSON [
+    "-D USE_RAPIDJSON=ON"
+  ];
 
   NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
 
