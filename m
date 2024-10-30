From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upscayl: migrate to by-name
Date: Wed, 30 Oct 2024 10:08:36 +0000
Message-ID: <352338.patch.528ffc4e7fc6@nixpkgs.nixlore.dev>
In-Reply-To: <352338@nixpkgs.nixlore.dev>
References: <352338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352338/commits/528ffc4e7fc629d835f7114acc64c0c91aeadfa6
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/upscayl/default.nix | 41 -------------------
 pkgs/by-name/up/upscayl/package.nix           | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/graphics/upscayl/default.nix
 create mode 100644 pkgs/by-name/up/upscayl/package.nix

diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
deleted file mode 100644
index 202900983e14..000000000000
--- a/pkgs/applications/graphics/upscayl/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  appimageTools,
-  fetchurl,
-  lib,
-}: let
-  pname = "upscayl";
-  version = "2.11.5";
-
-  src = fetchurl {
-    url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
-    hash = "sha256-owxSm8t7rHM5ywJPp8sJQ5aAyNKgrbyJY6qFp78/UhM=";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-  appimageTools.wrapType2 {
-    inherit pname version src;
-
-    extraPkgs = pkgs: [ pkgs.vulkan-headers pkgs.vulkan-loader ];
-
-    extraInstallCommands = ''
-      mkdir -p $out/share/{applications,pixmaps}
-
-      cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-      cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
-
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
-    '';
-
-    meta = with lib; {
-      description = "Free and Open Source AI Image Upscaler";
-      homepage = "https://upscayl.github.io/";
-      maintainers = with maintainers; [icy-thought];
-      license = licenses.agpl3Plus;
-      platforms = platforms.linux;
-      mainProgram = "upscayl";
-    };
-  }
diff --git a/pkgs/by-name/up/upscayl/package.nix b/pkgs/by-name/up/upscayl/package.nix
new file mode 100644
index 000000000000..202900983e14
--- /dev/null
+++ b/pkgs/by-name/up/upscayl/package.nix
@@ -0,0 +1,41 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}: let
+  pname = "upscayl";
+  version = "2.11.5";
+
+  src = fetchurl {
+    url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
+    hash = "sha256-owxSm8t7rHM5ywJPp8sJQ5aAyNKgrbyJY6qFp78/UhM=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+  appimageTools.wrapType2 {
+    inherit pname version src;
+
+    extraPkgs = pkgs: [ pkgs.vulkan-headers pkgs.vulkan-loader ];
+
+    extraInstallCommands = ''
+      mkdir -p $out/share/{applications,pixmaps}
+
+      cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+      cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
+
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
+
+    meta = with lib; {
+      description = "Free and Open Source AI Image Upscaler";
+      homepage = "https://upscayl.github.io/";
+      maintainers = with maintainers; [icy-thought];
+      license = licenses.agpl3Plus;
+      platforms = platforms.linux;
+      mainProgram = "upscayl";
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c39a5cd60f6..69606055cc5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26489,8 +26489,6 @@ with pkgs;
 
   upower = callPackage ../os-specific/linux/upower { };
 
-  upscayl = callPackage ../applications/graphics/upscayl { };
-
   usbguard = callPackage ../os-specific/linux/usbguard { };
 
   usbguard-notifier = callPackage ../os-specific/linux/usbguard-notifier { };
