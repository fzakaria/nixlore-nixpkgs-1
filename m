From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hamrs: prepare to add darwin, modernize
Date: Sun, 16 Mar 2025 21:39:07 +0000
Message-ID: <390502.patch.057be5b68e92@nixpkgs.nixlore.dev>
In-Reply-To: <390502@nixpkgs.nixlore.dev>
References: <390502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390502/commits/057be5b68e9201d33b817c3dd6d5071914372fc5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs/linux.nix   | 48 ++++++++++++++++++++++++++++
 pkgs/by-name/ha/hamrs/package.nix | 52 +++++++------------------------
 2 files changed, 60 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ha/hamrs/linux.nix

diff --git a/pkgs/by-name/ha/hamrs/linux.nix b/pkgs/by-name/ha/hamrs/linux.nix
new file mode 100644
index 000000000000..b163d407f39b
--- /dev/null
+++ b/pkgs/by-name/ha/hamrs/linux.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  appimageTools,
+  fetchurl,
+  pname,
+  version,
+  meta,
+}:
+
+let
+  suffix =
+    {
+      aarch64-linux = "linux-armv7l";
+      x86_64-linux = "linux-x86_64";
+      i686-linux = "linux-i386";
+    }
+    .${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+appimageTools.wrapType2 rec {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${version}/hamrs-${version}-${suffix}.AppImage";
+    hash =
+      {
+        aarch64-linux = "sha256-nBW8q7LVWQz93LkTc+c36H+2ymLLwLKfxePUwEm3D2E=";
+        x86_64-linux = "sha256-tplp7TADvbxkk5qBb4c4zm4mrzrVtW/WVUjiolBBJHc=";
+        i686-linux = "sha256-PllxLMBsPCedKU7OUN0nqi4qtQ57l2Z+huLfkfaBfT4=";
+      }
+      .${stdenvNoCC.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      cp -r ${contents}/usr/share/icons $out/share
+    '';
+
+  inherit meta;
+}
diff --git a/pkgs/by-name/ha/hamrs/package.nix b/pkgs/by-name/ha/hamrs/package.nix
index 45937658d4bb..28d446b2db76 100644
--- a/pkgs/by-name/ha/hamrs/package.nix
+++ b/pkgs/by-name/ha/hamrs/package.nix
@@ -1,56 +1,28 @@
 {
-  appimageTools,
   lib,
-  fetchurl,
-  stdenv,
+  stdenvNoCC,
+  callPackage,
 }:
 
 let
-  suffix =
-    {
-      aarch64-linux = "linux-armv7l";
-      x86_64-linux = "linux-x86_64";
-      i686-linux = "linux-i386";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-in
-appimageTools.wrapType2 rec {
   pname = "hamrs";
   version = "1.0.7";
 
-  src = fetchurl {
-    url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${version}/hamrs-${version}-${suffix}.AppImage";
-    hash =
-      {
-        aarch64-linux = "sha256-nBW8q7LVWQz93LkTc+c36H+2ymLLwLKfxePUwEm3D2E=";
-        x86_64-linux = "sha256-tplp7TADvbxkk5qBb4c4zm4mrzrVtW/WVUjiolBBJHc=";
-        i686-linux = "sha256-PllxLMBsPCedKU7OUN0nqi4qtQ57l2Z+huLfkfaBfT4=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  };
-
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-      cp -r ${contents}/usr/share/icons $out/share
-    '';
-
-  meta = with lib; {
-    description = "A simple, portable logger tailored for activities like Parks on the Air, Field Day, and more.";
+  meta = {
+    description = "Simple, portable logger tailored for activities like Parks on the Air, Field Day, and more.";
     homepage = "https://hamrs.app/";
-    license = licenses.unfree;
-    maintainers = [ maintainers.jhollowe ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      jhollowe
+    ];
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
       "i686-linux"
     ];
     mainProgram = "hamrs";
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
-}
+in
+callPackage ./linux.nix { inherit pname version meta; }
