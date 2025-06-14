From: "fym998" <61316972+fym998@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: add multiple JDK support
Date: Sat, 14 Jun 2025 15:14:07 +0000
Message-ID: <416717.patch.e034c622f807@nixpkgs.nixlore.dev>
In-Reply-To: <416717@nixpkgs.nixlore.dev>
References: <416717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416717/commits/e034c622f807f3d33eb40805bc47aba4abb3b217
X-GitHub-Login: fym998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmcl/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 4a1b9a9b1c0c..867d97f8c374 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -6,7 +6,15 @@
   wrapGAppsHook3,
   copyDesktopItems,
   imagemagick,
-  jre,
+  jdk,
+  jdk17,
+  jdk21,
+  hmclJdk ? jdk,
+  minecraftJdks ? [
+    jdk
+    jdk17
+    jdk21
+  ],
   xorg,
   glib,
   libGL,
@@ -96,9 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preFixup
 
-      makeBinaryWrapper ${jre}/bin/java $out/bin/hmcl \
+      makeBinaryWrapper ${hmclJdk}/bin/java $out/bin/hmcl \
         --add-flags "-jar $out/lib/hmcl/hmcl.jar" \
         --set LD_LIBRARY_PATH ${libpath} \
+        --prefix PATH : "${lib.makeBinPath minecraftJdks}"\
         ''${gappsWrapperArgs[@]}
 
       runHook postFixup
@@ -111,6 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ daru-san ];
-    inherit (jre.meta) platforms;
+    inherit (hmclJdk.meta) platforms;
   };
 })
