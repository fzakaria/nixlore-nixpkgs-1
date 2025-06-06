From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Fri, 06 Jun 2025 21:18:36 +0000
Message-ID: <411069.r2906164511@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#pullrequestreview-2906164511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm for the most part, but the .pc file is indented and we could also enable a tests for it,

:clipboard: proposed patch
```patch
diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
index 2923bd34a5a1..9662ea825d39 100644
--- a/pkgs/by-name/mi/miniaudio/package.nix
+++ b/pkgs/by-name/mi/miniaudio/package.nix
@@ -2,38 +2,42 @@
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
+  postInstall = ''
     mkdir -p $out/include
     mkdir -p $out/lib/pkgconfig

-    cp $src/miniaudio.h $out/
     cp $src/miniaudio.h $out/include
+    ln -s $out/include/miniaudio.h $out

     cp -r $src/extras $out/

-    echo "prefix=$out
-      includedir=$out/include
+    cat <<EOF >$out/lib/pkgconfig/miniaudio.pc
+    prefix=$out
+    includedir=$out/include

-      Name: miniaudio
-      Description: An audio playback and capture library in a single source file.
-      Version: ${version}
-      Cflags: -I$out/include
-      Libs: -lm -lpthread -latomic
-    " > $out/lib/pkgconfig/miniaudio.pc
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
@@ -43,6 +47,7 @@ stdenv.mkDerivation rec {
       mit0
     ];
     maintainers = [ maintainers.jansol ];
+    pkgConfigModules = [ "miniaudio" ];
     platforms = platforms.all;
   };
-}
+})
```
_How to apply (pick either):_

a. `curl -L "https://gist.github.com/pbsds/3feed6a7ca1fb0c20b66894e8c036ce7/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
