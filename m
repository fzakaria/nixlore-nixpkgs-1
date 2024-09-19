From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] libplist: 2.6.0 -> 2.6.0-unstable-05-19
Date: Thu, 19 Sep 2024 00:18:04 +0000
Message-ID: <342912.patch.d2403034fce9@nixpkgs.nixlore.dev>
In-Reply-To: <342912@nixpkgs.nixlore.dev>
References: <342912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342912/commits/d2403034fce9b7d0bf01c69219d25c3d6e3341dc
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libplist/default.nix            | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libplist/default.nix b/pkgs/development/libraries/libplist/default.nix
index eeabf62e1c81..7389c31a2db6 100644
--- a/pkgs/development/libraries/libplist/default.nix
+++ b/pkgs/development/libraries/libplist/default.nix
@@ -8,19 +8,19 @@
 , python3
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libplist";
-  version = "2.6.0";
-
-  outputs = [ "bin" "dev" "out" ] ++ lib.optional enablePython "py";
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
 
+  outputs = [ "bin" "dev" "out" ] ++ lib.optional enablePython "py";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -31,8 +31,10 @@ stdenv.mkDerivation rec {
     python3.pkgs.cython
   ];
 
+  doCheck = true;
+
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   configureFlags = [
@@ -41,8 +43,6 @@ stdenv.mkDerivation rec {
     "--without-cython"
   ];
 
-  doCheck = true;
-
   postFixup = lib.optionalString enablePython ''
     moveToOutput "lib/${python3.libPrefix}" "$py"
   '';
@@ -51,8 +51,8 @@ stdenv.mkDerivation rec {
     description = "Library to handle Apple Property List format in binary or XML";
     homepage = "https://github.com/libimobiledevice/libplist";
     license = licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [ frontear ];
     platforms = platforms.unix;
     mainProgram = "plistutil";
   };
-}
+})
