From: "Julius Kreutz" <julius@kreutz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoho-mail-desktop: init at 1.7.1
Date: Wed, 11 Dec 2024 06:39:02 +0000
Message-ID: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
In-Reply-To: <364133@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133/commits/d031581541192a37f8d710a16aa13bdce922cbfa
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail-desktop/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoho-mail-desktop/package.nix

diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
new file mode 100644
index 000000000000..a89e64f3e123
--- /dev/null
+++ b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "zoho-mail-desktop";
+  version = "1.7.1";
+
+  src = fetchurl {
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
+    hash = "sha256-KLDJl91vfTdDtUQ5maDuCBU1HJQf4V0VEnplAc4ytZM=";
+  };
+
+  extracted = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cp -r ${extracted}/usr/share/icons $out/share/
+    cp ${extracted}/zoho-mail-desktop.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=zoho-mail-desktop'
+  '';
+
+  meta = {
+    description = "Zoho Mail Desktop Lite client";
+    homepage = "https://www.zoho.com/mail/desktop/";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.juliuskreutz ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "zoho-mail-desktop";
+  };
+}
