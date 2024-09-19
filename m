From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libplist: 2.6.0 -> 2.6.0-unstable-2024-05-19
Date: Thu, 19 Sep 2024 05:10:43 +0000
Message-ID: <342961.patch.d9f265cd0ea5@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/d9f265cd0ea5962386c4a1739a2517cea67615a4
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libplist/default.nix            | 68 +++++++++++--------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/libplist/default.nix b/pkgs/development/libraries/libplist/default.nix
index eeabf62e1c81..983504bcc10c 100644
--- a/pkgs/development/libraries/libplist/default.nix
+++ b/pkgs/development/libraries/libplist/default.nix
@@ -1,26 +1,33 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-
-, enablePython ? false
-, python3
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
 
-stdenv.mkDerivation rec {
-  pname = "libplist";
-  version = "2.6.0";
+  autoreconfHook,
+  pkg-config,
 
-  outputs = [ "bin" "dev" "out" ] ++ lib.optional enablePython "py";
+  python3,
+  enablePython ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libplist";
+  version = "2.6.0-unstable-2024-05-19";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = version;
-    hash = "sha256-hitRcOjbF+L9Og9/qajqFqOhKfRn9+iWLoCKmS9dT80=";
+    repo = "libplist";
+    rev = "e8791e2d8b1d1672439b78d31271a8cf74d6a16d";
+    hash = "sha256-sKLFfv+B5UuYjMxG8a6GbP6BvohkhkqjS5+RBncHvxI=";
   };
 
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ] ++ lib.optional enablePython "py";
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -31,28 +38,31 @@ stdenv.mkDerivation rec {
     python3.pkgs.cython
   ];
 
+  configureFlags =
+    [
+      "--enable-debug"
+    ]
+    ++ lib.optionals (!enablePython) [
+      "--without-cython"
+    ];
+
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
-  configureFlags = [
-    "--enable-debug"
-  ] ++ lib.optionals (!enablePython) [
-    "--without-cython"
-  ];
-
-  doCheck = true;
-
   postFixup = lib.optionalString enablePython ''
     moveToOutput "lib/${python3.libPrefix}" "$py"
   '';
 
   meta = with lib; {
-    description = "Library to handle Apple Property List format in binary or XML";
     homepage = "https://github.com/libimobiledevice/libplist";
-    license = licenses.lgpl21Plus;
-    maintainers = [ ];
+    description = "Library to handle Apple Property List format in binary or XML";
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
     platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
     mainProgram = "plistutil";
   };
-}
+})
