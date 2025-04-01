From: "Denis Bueno" <dbueno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump NuSMV to 2.7.0
Date: Tue, 01 Apr 2025 19:47:30 +0000
Message-ID: <395267.patch.07a75f055e26@nixpkgs.nixlore.dev>
In-Reply-To: <395267@nixpkgs.nixlore.dev>
References: <395267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395267/commits/07a75f055e26a607ffff0d955109a8918479acca
X-GitHub-Login: dbueno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed x86_32 because binaries aren't available
- Added Darwin x86_64 binary
---
 pkgs/by-name/nu/nusmv/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nu/nusmv/package.nix b/pkgs/by-name/nu/nusmv/package.nix
index 456970b7ee0a..0e7bcad3cc9e 100644
--- a/pkgs/by-name/nu/nusmv/package.nix
+++ b/pkgs/by-name/nu/nusmv/package.nix
@@ -7,32 +7,32 @@
 
 stdenv.mkDerivation rec {
   pname = "NuSMV";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src =
     with stdenv;
     fetchurl (
       if isx86_64 && isLinux then
         {
-          url = "https://nusmv.fbk.eu/distrib/NuSMV-${version}-linux64.tar.gz";
-          sha256 = "1370x2vwjndv9ham5q399nn84hvhm1gj1k7pq576qmh4pi12xc8i";
+          url = "https://nusmv.fbk.eu/distrib/${version}/NuSMV-${version}-linux64.tar.xz";
+          sha256 = "019d1pa5aw58n11is1024hs8d520b3pp2iyix78vp04yv7wd42l8";
         }
-      else if isx86_32 && isLinux then
+      else if isx86_64 && isDarwin then
         {
-          url = "https://nusmv.fbk.eu/distrib/NuSMV-${version}-linux32.tar.gz";
-          sha256 = "1qf41czwbqxlrmv0rv2daxgz2hljza5xks85sx3dhwpjy2iav9jb";
+          url = "https://nusmv.fbk.eu/distrib/${version}/NuSMV-${version}-macos-universal.tar.xz";
+          sha256 = "098wllv4yx284qv9nsi8kd5pgh10cr1hig01a1p2rxgfmrki52wm";
         }
       else
-        throw "only linux x86_64 and x86_32 are currently supported"
+        throw "only linux and mac x86_64 are currently supported"
     );
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
   installPhase = ''
     install -m755 -D bin/NuSMV $out/bin/NuSMV
     install -m755 -D bin/ltl2smv $out/bin/ltl2smv
     cp -r include $out/include
-    cp -r share $out/share
+    cp -r lib $out/lib
   '';
 
   meta = with lib; {
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://nusmv.fbk.eu/";
     maintainers = with maintainers; [ mgttlinger ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
