From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxmp: modernize
Date: Sat, 26 Apr 2025 20:32:55 +0000
Message-ID: <402124.patch.54c15419bea7@nixpkgs.nixlore.dev>
In-Reply-To: <402124@nixpkgs.nixlore.dev>
References: <402124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402124/commits/54c15419bea7100da112f04bb2fe426c5ba196a7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxmp/package.nix | 57 ++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libxmp/package.nix b/pkgs/by-name/li/libxmp/package.nix
index d8b8ba0f3b40..8bcd45813903 100644
--- a/pkgs/by-name/li/libxmp/package.nix
+++ b/pkgs/by-name/li/libxmp/package.nix
@@ -1,27 +1,62 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  docutils,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libxmp";
   version = "4.6.2";
 
-  meta = with lib; {
+  src = fetchFromGitHub {
+    owner = "libxmp";
+    repo = "libxmp";
+    tag = "libxmp-${finalAttrs.version}";
+    hash = "sha256-AfHathuBmF9OhtTyt8WabZKzFtnAkX1YeiYFF079z80=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    docutils
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "BUILD_STATIC" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "WITH_UNIT_TESTS" finalAttrs.doCheck)
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "libxmp-(.*)"
+    ];
+  };
+
+  meta = {
     description = "Extended module player library";
     homepage = "https://xmp.sourceforge.net/";
+    changelog = "https://github.com/libxmp/libxmp/releases/tag/${finalAttrs.src.tag}";
     longDescription = ''
       Libxmp is a library that renders module files to PCM data. It supports
       over 90 mainstream and obscure module formats including Protracker (MOD),
       Scream Tracker 3 (S3M), Fast Tracker II (XM), and Impulse Tracker (IT).
     '';
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
-  };
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xmp/libxmp/${pname}-${version}.tar.gz";
-    sha256 = "sha256-rKwXBb4sT7TS1w3AV1mFO6aqt0eoPeV2sIJ4TUb1pLk=";
+    maintainers = with lib.maintainers; [ ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
   };
-}
+})
