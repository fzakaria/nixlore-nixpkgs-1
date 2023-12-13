From: "heisfer" <heisfer@refract.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigma-file-manager: init at 1.7.0
Date: Wed, 13 Dec 2023 11:19:44 +0000
Message-ID: <273954.patch.4b97f4964448@nixpkgs.nixlore.dev>
In-Reply-To: <273954@nixpkgs.nixlore.dev>
References: <273954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273954/commits/4b97f496444821dc7c145ba859ca4943ae0f260e
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sigma-file-manager: Version name missing
---
 .../by-name/si/sigma-file-manager/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/si/sigma-file-manager/package.nix

diff --git a/pkgs/by-name/si/sigma-file-manager/package.nix b/pkgs/by-name/si/sigma-file-manager/package.nix
new file mode 100644
index 000000000000..844951f27df1
--- /dev/null
+++ b/pkgs/by-name/si/sigma-file-manager/package.nix
@@ -0,0 +1,36 @@
+{ appimageTools
+, fetchurl
+, lib
+,
+}:
+let
+  pname = "sigma-file-manager";
+  version = "1.7.0";
+  src = fetchurl {
+    url = "https://github.com/aleksey-hoffman/sigma-file-manager/releases/download/v${version}/Sigma-File-Manager-${version}-Linux-Debian.AppImage";
+    hash = "sha256-UZK45HvPrnomdhQe76ntKWNuF+fkyOCVhU4WAyjMxY4=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+
+      # Installs .desktop files
+      install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
+      install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
+
+  meta = with lib; {
+    description = "An open-source, quickly evolving, modern file manager (explorer / finder) app";
+    homepage = "https://github.com/aleksey-hoffman/sigma-file-manager";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.agpl3Plus;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ heisfer ];
+    mainProgram = "sigma-file-manager";
+  };
+}
