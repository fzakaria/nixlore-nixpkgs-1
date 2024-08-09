From: "schnow265" <thesnowbox@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: init at 3.1.1
Date: Fri, 09 Aug 2024 19:09:37 +0000
Message-ID: <333514.patch.89162a75ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <333514@nixpkgs.nixlore.dev>
References: <333514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333514/commits/89162a75ab2cf532aa618ac07c3d530d86899c40
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/en/ente-auth/package.nix

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
new file mode 100644
index 000000000000..ecfb46fd6068
--- /dev/null
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -0,0 +1,42 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+let
+  pname = "ente-auth";
+  version = "3.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/ente-io/ente/releases/download/auth-v${version}/ente-auth-v${version}-x86_64.AppImage";
+    hash = "sha256-RcH+1YM6gPneVbv158LejClkrCNnAwr6K5hKbcyvTMI=";
+  };
+
+  appimageContents = appimageTools.extractType1 { inherit pname version src; };
+in
+
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/ente_auth.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/ente_auth.desktop \
+      --replace-fail 'Exec=LD_LIBRARY_PATH=usr/lib ente_auth' 'Exec=ente-auth'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  extraPkgs = pkgs: [
+    pkgs.libepoxy
+    pkgs.brotli
+  ];
+
+  meta = {
+    description = "An end-to-end encrypted, cross platform and free app for storing your 2FA codes with cloud backups.";
+    homepage = "https://ente.io/auth";
+    changelog = "https://github.com/ente-io/ente/releases/tag/auth-v${version}";
+    license = lib.licenses.agpl3Only;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ente-auth";
+    maintainers = with lib.maintainers; [ schnow265 ];
+  };
+}
