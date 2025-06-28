From: "Alexandru Tocar" <65486851+alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtool: init at 1.13.0
Date: Sat, 28 Jun 2025 05:54:17 +0000
Message-ID: <420696.patch.77059a74be10@nixpkgs.nixlore.dev>
In-Reply-To: <420696@nixpkgs.nixlore.dev>
References: <420696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420696/commits/77059a74be100968f42e353b755c7ecc70b89112
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtool/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtool/package.nix

diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
new file mode 100644
index 000000000000..66a526e4bcda
--- /dev/null
+++ b/pkgs/by-name/xt/xtool/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  stdenv,
+}:
+
+let
+  pname = "xtool";
+  version = "1.13.0";
+
+  src =
+    fetchurl
+      {
+        aarch64-linux = {
+          url = "https://github.com/xtool-org/xtool/releases/download/${version}/xtool-aarch64.AppImage";
+          hash = "sha256-/XfzfxHqXswv44ee6UiUyy5eJIQM57QQ695/JwPnNow=";
+        };
+        x86_64-linux = {
+          url = "https://github.com/xtool-org/xtool/releases/download/${version}/xtool-x86_64.AppImage";
+          hash = "sha256-eyXlXS5/+hGYIGr6Ndf1Xxnn4J0I/UoaU4SmZRyK8Sc=";
+        };
+      }
+      .${stdenv.hostPlatform.system} or (throw "xtool: ${stdenv.hostPlatform.system} is unsupported.");
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.swift
+    pkgs.usbmuxd
+  ];
+
+  meta = {
+    description = "Cross-platform Xcode replacement";
+    homepage = "https://xtool.sh";
+    changelog = "https://github.com/xtool-org/xtool/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "xtool";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
