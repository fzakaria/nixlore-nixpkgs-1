From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rectangle: move to pkgs/by-name, format
Date: Sat, 03 Aug 2024 21:54:44 +0000
Message-ID: <332086.patch.f45019f57be4@nixpkgs.nixlore.dev>
In-Reply-To: <332086@nixpkgs.nixlore.dev>
References: <332086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332086/commits/f45019f57be4b5865389b254d746d806d5f3d8e8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rectangle/package.nix         | 47 +++++++++++++++++++
 pkgs/os-specific/darwin/rectangle/default.nix | 44 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/re/rectangle/package.nix
 delete mode 100644 pkgs/os-specific/darwin/rectangle/default.nix

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
new file mode 100644
index 000000000000..92635ca6c059
--- /dev/null
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "rectangle";
+  version = "0.80";
+
+  src = fetchurl {
+    url = "https://github.com/rxhanson/Rectangle/releases/download/v${version}/Rectangle${version}.dmg";
+    hash = "sha256-CmYhMnEhn3UK82RXuT1KQhAoK/0ewcUU6h73el2Lpw8=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Rectangle.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/rxhanson/Rectangle";
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Move and resize windows in macOS using keyboard shortcuts or snap areas";
+    homepage = "https://rectangleapp.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [
+      Intuinewin
+      wegank
+    ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/os-specific/darwin/rectangle/default.nix b/pkgs/os-specific/darwin/rectangle/default.nix
deleted file mode 100644
index fbf13963e49e..000000000000
--- a/pkgs/os-specific/darwin/rectangle/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, undmg
-, gitUpdater
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "rectangle";
-  version = "0.80";
-
-  src = fetchurl {
-    url = "https://github.com/rxhanson/Rectangle/releases/download/v${version}/Rectangle${version}.dmg";
-    hash = "sha256-CmYhMnEhn3UK82RXuT1KQhAoK/0ewcUU6h73el2Lpw8=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ undmg ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Rectangle.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/rxhanson/Rectangle";
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Move and resize windows in macOS using keyboard shortcuts or snap areas";
-    homepage = "https://rectangleapp.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.darwin;
-    maintainers = with maintainers; [ Intuinewin wegank ];
-    license = licenses.mit;
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 543c60b3298e..65eb84e155a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27324,8 +27324,6 @@ with pkgs;
 
   reap = callPackage ../os-specific/linux/reap { };
 
-  rectangle = callPackage ../os-specific/darwin/rectangle { };
-
   regionset = callPackage ../os-specific/linux/regionset { };
 
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
