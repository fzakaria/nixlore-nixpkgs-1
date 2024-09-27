From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navicat-premium: init at 17.1.6
Date: Fri, 27 Sep 2024 04:25:34 +0000
Message-ID: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
In-Reply-To: <344796@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796/commits/a489be62149d4ec855977135c578c14d188d99a4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navicat-premium/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/na/navicat-premium/package.nix

diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
new file mode 100644
index 000000000000..d4b6c8d1c2fc
--- /dev/null
+++ b/pkgs/by-name/na/navicat-premium/package.nix
@@ -0,0 +1,35 @@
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
+    description = "Database development tool that allows you to simultaneously connect to many databases";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "navicat-premium";
+  };
+}
