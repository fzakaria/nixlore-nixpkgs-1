From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navicat-premium: init at 17.1.6
Date: Thu, 28 Nov 2024 18:39:05 +0000
Message-ID: <359921.patch.a40309842dae@nixpkgs.nixlore.dev>
In-Reply-To: <359921@nixpkgs.nixlore.dev>
References: <359921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359921/commits/a40309842dae555b691f7b4a491bb1b5eca617f9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navicat-premium/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/na/navicat-premium/package.nix

diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
new file mode 100644
index 000000000000..cf0b8d125dc1
--- /dev/null
+++ b/pkgs/by-name/na/navicat-premium/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchurl,
+  appimageTools,
+  lib,
+}:
+let
+  pname = "navicat-premium";
+  version = "17.1.6";
+  src = fetchurl {
+    url = "https://web.archive.org/web/20241127151816/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";
+    hash = "sha256-pH5hjHRuN29yBvsBrskCcwgXRUZ95iwEse2O3IiIvGo=";
+  };
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    cp -r ${appimageContents}/usr/share $out/share
+    substituteInPlace $out/share/applications/navicat.desktop \
+      --replace-fail "Exec=navicat" "Exec=navicat-premium"
+  '';
+
+  meta = {
+    homepage = "https://www.navicat.com/products/navicat-premium";
+    changelog = "https://www.navicat.com/en/products/navicat-premium-release-note";
+    description = "Database development tool that allows you to simultaneously connect to many databases";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "navicat-premium";
+  };
+}
