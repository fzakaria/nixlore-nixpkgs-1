From: "wenjin" <hewenjin94@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hiddify-next: init at 1.1.1
Date: Wed, 10 Apr 2024 11:42:22 +0000
Message-ID: <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
In-Reply-To: <303085@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085/commits/32b565fabbf5c28cdf4df45460941cdbf0a67abe
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init with appimage version
---
 pkgs/by-name/hi/hiddify-next/package.nix | 40 ++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/hi/hiddify-next/package.nix

diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
new file mode 100644
index 000000000000..86211517172f
--- /dev/null
+++ b/pkgs/by-name/hi/hiddify-next/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "hiddify-next";
+  version = "1.1.1";
+  src = fetchurl {
+    url = "https://github.com/hiddify/hiddify-next/releases/download/v${version}/Hiddify-Linux-x64.AppImage";
+    hash = "sha256-T4BWxhJ7q13KE1rvvFsnXhs2XVEmNkFTJbJ4e8PCg+0=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: with pkgs; [ libepoxy ];
+  extraInstallCommands = ''
+    mv $out/bin/hiddify-next $out/bin/hiddify
+    install -Dm644 ${appimageContents}/hiddify.desktop $out/share/applications/hiddify.desktop
+    cp -a ${appimageContents}/usr/share/icons $out/share/
+
+    substituteInPlace $out/share/applications/hiddify.desktop \
+      --replace-quiet 'LD_LIBRARY_PATH=usr/lib ' ''''''
+  '';
+
+  meta = with lib; {
+    description = "Multi-platform auto-proxy client (appimage version)";
+    longDescription = ''
+      Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc.
+    '';
+    homepage = "https://github.com/hiddify/hiddify-next";
+    license = licenses.cc-by-nc-sa-40;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ wenjinnn ];
+    mainProgram = "hiddify";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
