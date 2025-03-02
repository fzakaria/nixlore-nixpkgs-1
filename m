From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdevelop: init at 5.5.224
Date: Sun, 02 Mar 2025 06:35:02 +0000
Message-ID: <386320.patch.8b6e764108c3@nixpkgs.nixlore.dev>
In-Reply-To: <386320@nixpkgs.nixlore.dev>
References: <386320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386320/commits/8b6e764108c30c05843a4bc1882c509dad0e867f
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdevelop/package.nix

diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
new file mode 100644
index 000000000000..f881d83dea3f
--- /dev/null
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+}:
+let
+  version = "5.5.224";
+  pname = "gdevelop";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}.AppImage";
+        sha256 = "sha256-/o7Yyu5BjRfpg4Tl0ZwN6/KD9Kg4LcEmUqlO7NE/dew=";
+      }
+    else
+      throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
+
+  appimageContents = appimageTools.extractType2 { inherit pname src; };
+
+  dontPatchELF = true;
+
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  meta = {
+    description = "Graphical Game Development Studio";
+    homepage = "https://gdevelop.io/";
+    downloadPage = "https://github.com/4ian/GDevelop/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ tombert ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+}
