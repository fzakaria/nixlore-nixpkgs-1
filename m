From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nwjs: go all in with autoPatchelfHook
Date: Tue, 26 Dec 2023 20:42:06 +0000
Message-ID: <276962.patch.f8442271a14a@nixpkgs.nixlore.dev>
In-Reply-To: <276962@nixpkgs.nixlore.dev>
References: <276962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276962/commits/f8442271a14a8520f58c2fb61ef4ad4f2c8a28dd
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: robert manchester <86313040+robert-manchester@users.noreply.github.com>
(cherry picked from commit 52c2996076cbf3ef8209024c23b983f9d85903ea)
---
 pkgs/development/tools/nwjs/default.nix | 39 ++++++++-----------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 56cce99d7222..a4d058fc338c 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -21,7 +21,6 @@
 , libuuid
 , libxcb
 , libxkbcommon
-, makeWrapper
 , mesa
 , nspr
 , nss
@@ -84,10 +83,11 @@ let
     extraOutputsToInstall = [ "lib" "out" ];
   };
 
+  version = "0.82.0";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "nwjs";
-  version = "0.82.0";
+  inherit version;
 
   src =
     let flavor = if sdk then "sdk-" else "";
@@ -101,48 +101,33 @@ stdenv.mkDerivation rec {
       }."${flavor + bits}";
     };
 
-  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
-  runtimeDependencies = [ sqlite libuuid udev ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ nwEnv ];
+  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [ nwEnv stdenv.cc.libc stdenv.cc.cc ];
+
+  installPhase = ''
+      runHook preInstall
 
-  installPhase =
-    let ccPath = lib.makeLibraryPath [ stdenv.cc.cc ];
-    in
-    ''
       mkdir -p $out/share/nwjs
       cp -R * $out/share/nwjs
       find $out/share/nwjs
 
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/share/nwjs/nw
-
       ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
 
-      libpath="$out/share/nwjs/lib/"
-      for f in "$libpath"/*.so; do
-        patchelf --set-rpath "${nwEnv}/lib:${ccPath}:$libpath" "$f"
-      done
-      patchelf --set-rpath "${nwEnv}/lib:${nwEnv}/lib64:${ccPath}:$libpath" $out/share/nwjs/nw
-      # check, whether all RPATHs are correct (all dependencies found)
-      checkfile=$(mktemp)
-      for f in "$libpath"/*.so "$out/share/nwjs/nw"; do
-         (echo "$f:";
-          ldd "$f"  ) > "$checkfile"
-      done
-      if <"$checkfile" grep -e "not found"; then
-        cat "$checkfile"
-        exit 1
-      fi
-
       mkdir -p $out/bin
       ln -s $out/share/nwjs/nw $out/bin
 
       mkdir $out/lib
       ln -s $out/share/nwjs/lib/libnw.so $out/lib/libnw.so
+
+      runHook postInstall
     '';
 
   meta = with lib; {
     description = "An app runtime based on Chromium and node.js";
     homepage = "https://nwjs.io/";
     platforms = [ "i686-linux" "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = [ maintainers.offline ];
     license = licenses.bsd3;
   };
