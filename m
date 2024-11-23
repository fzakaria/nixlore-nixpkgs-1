From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] retroarch: use makeBinaryWrapper
Date: Sat, 23 Nov 2024 11:45:03 +0000
Message-ID: <358405.patch.600ffd15b214@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/600ffd15b2141a19341b23b28cdd579fc63122f0
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 6 +++---
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 9de1b19b6179..c34dd7e92469 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -21,7 +21,7 @@
   libxkbcommon,
   libxml2,
   libXxf86vm,
-  makeWrapper,
+  makeBinaryWrapper,
   mbedtls_2,
   mesa,
   nixosTests,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     qt5.wrapQtAppsHook
-  ] ++ lib.optional withWayland wayland ++ lib.optional (runtimeLibs != [ ]) makeWrapper;
+  ] ++ lib.optional withWayland wayland ++ lib.optional (runtimeLibs != [ ]) makeBinaryWrapper;
 
   buildInputs =
     [
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
         inherit
           lib
           libretro
-          makeWrapper
+          makeBinaryWrapper
           retroarch-bare
           runCommand
           symlinkJoin
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 5a8bc8e8f017..f6c60a2a7374 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -1,7 +1,7 @@
 {
   lib,
   libretro,
-  makeWrapper,
+  makeBinaryWrapper,
   retroarch-bare,
   runCommand,
   symlinkJoin,
@@ -41,7 +41,7 @@ symlinkJoin {
 
   paths = [ retroarch-bare ] ++ cores;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   passthru = {
     inherit cores;
