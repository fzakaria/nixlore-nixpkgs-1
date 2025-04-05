From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waveterm: refactor
Date: Sat, 05 Apr 2025 00:57:27 +0000
Message-ID: <396167.patch.da701568d287@nixpkgs.nixlore.dev>
In-Reply-To: <396167@nixpkgs.nixlore.dev>
References: <396167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396167/commits/da701568d287ecf5723f3eb4d109a803de4fbe3b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index ace5cf69ff8f..6a6a851d765a 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -24,11 +24,9 @@
   nss,
   nspr,
   vips,
-  wrapGAppsHook3,
   udev,
   libGL,
   unzip,
-  makeWrapper,
 }:
 let
   selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
@@ -72,8 +70,6 @@ let
     nativeBuildInputs = [
       dpkg
       autoPatchelfHook
-      wrapGAppsHook3
-      makeWrapper
     ];
 
     buildInputs = [
@@ -99,29 +95,27 @@ let
       vips
     ];
 
-    runtimeDependencies = map lib.getLib [
-      udev
-    ];
-
     installPhase = ''
       runHook preInstall
 
-      cp -r opt $out
+      mkdir -p $out/bin $out/app
+      cp -r opt/Wave $out/app/waveterm
       cp -r usr/share $out/share
       substituteInPlace $out/share/applications/waveterm.desktop \
         --replace-fail "/opt/Wave/" ""
+      ln -s $out/app/waveterm/waveterm $out/bin/waveterm
 
       runHook postInstall
     '';
 
     preFixup = ''
-      mkdir $out/bin
-      makeWrapper $out/Wave/waveterm $out/bin/waveterm \
-        --prefix LD_LIBRARY_PATH : "${
+      patchelf --add-needed libGL.so.1 \
+        --add-rpath ${
           lib.makeLibraryPath [
             libGL
+            udev
           ]
-        }"
+        } $out/app/waveterm/waveterm
     '';
 
     meta = metaCommon // {
@@ -147,9 +141,7 @@ let
         };
       };
 
-    nativeBuildInputs = [
-      unzip
-    ];
+    nativeBuildInputs = [ unzip ];
 
     installPhase = ''
       runHook preInstall
