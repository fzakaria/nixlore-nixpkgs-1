From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fmtoy: 0-unstable-2024-06-07 -> 0-unstable-2024-06-11
Date: Mon, 08 Jul 2024 09:43:41 +0000
Message-ID: <325489.patch.3306e56e00fe@nixpkgs.nixlore.dev>
In-Reply-To: <325489@nixpkgs.nixlore.dev>
References: <325489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325489/commits/3306e56e00fe35c8725dd520b2c3fb7a00ad50ce
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmtoy/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fm/fmtoy/package.nix b/pkgs/by-name/fm/fmtoy/package.nix
index f61570c3d36b..7a5d6af3584e 100644
--- a/pkgs/by-name/fm/fmtoy/package.nix
+++ b/pkgs/by-name/fm/fmtoy/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , unstableGitUpdater
 , alsa-lib
+, cmake
 , libjack2
 , pkg-config
 , zlib
@@ -10,24 +11,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fmtoy";
-  version = "0-unstable-2024-06-07";
+  version = "0-unstable-2024-06-11";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "fmtoy";
-    rev = "1339600e2f5a4357f7a50f5c6ad49f3c7635adec";
-    hash = "sha256-1kjUPEklZyue/DYn0jSfmXLjF22C+im6klY+S5KCvhc=";
+    rev = "17d69350dcd7e2834e69f65420e5e3a8328b7e18";
     fetchSubmodules = true;
+    hash = "sha256-to842vUWEWGSQkD09Q22whrdtZpbSlwaY5LSS208sP8=";
   };
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace 'pkg-config' "$PKG_CONFIG"
+      --replace-fail 'pkg-config' "$PKG_CONFIG"
   '';
 
   strictDeps = true;
 
   nativeBuildInputs = [
+    cmake
     pkg-config
   ];
 
@@ -37,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  dontUseCmakeConfigure = true;
+
   enableParallelBuilding = true;
 
   buildFlags = [
