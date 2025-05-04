From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuspell: Fix RiscV cross-compile
Date: Sun, 04 May 2025 15:14:32 +0000
Message-ID: <404135.patch.a210ac613b3a@nixpkgs.nixlore.dev>
In-Reply-To: <404135@nixpkgs.nixlore.dev>
References: <404135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404135/commits/a210ac613b3ae48dfc006c2d58ba804d1d8b9638
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/nuspell/default.nix | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
index f2e7309b09ed..a4c5bc0813e7 100644
--- a/pkgs/development/libraries/nuspell/default.nix
+++ b/pkgs/development/libraries/nuspell/default.nix
@@ -7,6 +7,7 @@
   pkg-config,
   icu,
   catch2_3,
+  enableManpages ? !stdenv.buildPlatform.isRiscV64 && !stdenv.buildPlatform.isLoongArch64,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,15 +21,27 @@ stdenv.mkDerivation rec {
     hash = "sha256-U/lHSxpKsBnamf4ikE2aIjEPSU5fxjtuSmhZR0jxMAI=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    pandoc
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals enableManpages [
+      pandoc
+    ];
+
   buildInputs = [ catch2_3 ];
+
   propagatedBuildInputs = [ icu ];
 
-  cmakeFlags = [ "-DBUILD_TESTING=YES" ];
+  cmakeFlags =
+    [
+      "-DBUILD_TESTING=YES"
+    ]
+    ++ lib.optionals (!enableManpages) [
+      "-DBUILD_DOCS=OFF"
+    ];
+
   doCheck = true;
 
   outputs = [
