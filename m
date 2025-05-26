From: "h4rl" <h4rldev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniaudio: export miniaudio header
Date: Mon, 26 May 2025 09:50:41 +0000
Message-ID: <411069.patch.640036c10ee7@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069/commits/640036c10ee78ad7cff305c462cb6342a961b58f
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniaudio/package.nix | 34 +++++++++++++++++++++------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
index 5f591c1cecba..adece2e438ce 100644
--- a/pkgs/by-name/mi/miniaudio/package.nix
+++ b/pkgs/by-name/mi/miniaudio/package.nix
@@ -2,32 +2,52 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "miniaudio";
   version = "0.11.22";
 
   src = fetchFromGitHub {
     owner = "mackron";
     repo = "miniaudio";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-o/7sfBcrhyXEakccOAogQqm8dO4Szj1QSpaIHg6OSt4=";
   };
 
-  installPhase = ''
-    mkdir -p $out
-    cp -r $src/* $out/
+  postInstall = ''
+    mkdir -p $out/include
+    mkdir -p $out/lib/pkgconfig
+
+    cp $src/miniaudio.h $out/include
+    ln -s $out/include/miniaudio.h $out
+
+    cp -r $src/extras $out/
+
+    cat <<EOF >$out/lib/pkgconfig/miniaudio.pc
+    prefix=$out
+    includedir=$out/include
+
+    Name: miniaudio
+    Description: An audio playback and capture library in a single source file.
+    Version: $version
+    Cflags: -I$out/include
+    Libs: -lm -lpthread -latomic
+    EOF
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = with lib; {
     description = "Single header audio playback and capture library written in C";
     homepage = "https://github.com/mackron/miniaudio";
-    changelog = "https://github.com/mackron/miniaudio/blob/${src.rev}/CHANGES.md";
+    changelog = "https://github.com/mackron/miniaudio/blob/${finalAttrs.version}/CHANGES.md";
     license = with licenses; [
       unlicense # or
       mit0
     ];
     maintainers = [ maintainers.jansol ];
+    pkgConfigModules = [ "miniaudio" ];
     platforms = platforms.all;
   };
-}
+})
