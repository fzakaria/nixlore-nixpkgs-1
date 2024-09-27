From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: init at 2.10.0
Date: Fri, 27 Sep 2024 07:18:49 +0000
Message-ID: <344824.patch.a9c9efc92238@nixpkgs.nixlore.dev>
In-Reply-To: <344824@nixpkgs.nixlore.dev>
References: <344824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344824/commits/a9c9efc92238986885089b921ae7a3b27dedbb99
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitcomet/package.nix

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
new file mode 100644
index 000000000000..8b249d403ba6
--- /dev/null
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  webkitgtk_4_0,
+}:
+let
+  pname = "bitcomet";
+  version = "2.10.0";
+  src = fetchurl {
+    url = "https://download.bitcomet.com/linux/x86_64/BitComet-${version}-x86_64.AppImage";
+    hash = "sha256-HC9kThRuDcc7oWXuMeWe9g6P/v6GZQ8ho5sc4bNzsYw=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libxml2
+      libpng
+      webkitgtk_4_0
+    ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    install -m 444 ${appimageContents}/com.bitcomet.linux.desktop $out/share/applications/bitcomet.desktop
+    substituteInPlace $out/share/applications/bitcomet.desktop \
+      --replace-fail 'Exec=usr/bin/BitComet' 'Exec=bitcomet'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = {
+    homepage = "https://www.bitcomet.com";
+    description = "Free BitTorrent download client";
+    mainProgram = "bitcomet";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ aucub ];
+  };
+}
