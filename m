From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] artisan: init at 3.1.0
Date: Thu, 27 Mar 2025 14:43:18 +0000
Message-ID: <393753.patch.35def808e746@nixpkgs.nixlore.dev>
In-Reply-To: <393753@nixpkgs.nixlore.dev>
References: <393753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393753/commits/35def808e7460da4d685a31b2172473aeb77ac3c
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ar/artisan/package.nix

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
new file mode 100644
index 000000000000..4cd977e9dc6c
--- /dev/null
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "artisan";
+  version = "3.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/${pname}-linux-${version}.AppImage";
+    hash = "sha256-PkrqX2CflSCR1e+4Y4K12iuCrYqDMecD1vf8GKz1StQ=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
+    install -m 444 -D ${appimageContents}/artisan.png $out/share/applications/artisan.png
+  '';
+
+  meta = {
+    description = "visual scope for coffee roasters";
+    homepage = "https://artisan-scope.org/";
+    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${version}";
+    downloadPage = "https://github.com/artisan-roaster-scope/artisan/releases";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "artisan";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ bohreromir ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
