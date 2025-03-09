From: "Jacob Root" <me@rooty.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amazing-marvin: init at 1.68.0
Date: Sun, 09 Mar 2025 00:32:05 +0000
Message-ID: <388330.patch.4352a05bb32e@nixpkgs.nixlore.dev>
In-Reply-To: <388330@nixpkgs.nixlore.dev>
References: <388330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388330/commits/4352a05bb32eb999a84b43840f9ca7f9a034fc39
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazing-marvin/package.nix | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/am/amazing-marvin/package.nix

diff --git a/pkgs/by-name/am/amazing-marvin/package.nix b/pkgs/by-name/am/amazing-marvin/package.nix
new file mode 100644
index 000000000000..133db63ca732
--- /dev/null
+++ b/pkgs/by-name/am/amazing-marvin/package.nix
@@ -0,0 +1,37 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+
+let
+  pname = "amazing-marvin";
+  version = "1.68.0";
+
+  src = fetchurl {
+    url = "https://amazingmarvin.s3.amazonaws.com/Marvin-${version}.AppImage";
+    hash = "sha256-c6ql3loog0nU7dcCHe5ba7PEhcyQ+MwTTIAKKT5aOB4=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraInstallCommands = ''
+    install -Dm 444 ${appimageContents}/marvin.desktop -t $out/share/applications
+    install -Dm 444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/marvin.png \
+      -t $out/share/icons/hicolor/512x512/apps/
+    substituteInPlace $out/share/applications/marvin.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=amazing-marvin'
+  '';
+
+  meta = {
+    description = "Desktop client for Amazing Marvin";
+    homepage = "https://amazingmarvin.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ otisdog8 ];
+    mainProgram = "amazing-marvin";
+    platforms = [ "x86_64-linux" ];
+  };
+}
