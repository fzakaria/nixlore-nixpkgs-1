From: "moenchbohne" <122054278+moenchbohne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deskthing: init at 0.10.3
Date: Fri, 10 Jan 2025 15:51:00 +0000
Message-ID: <372690.patch.262f30e9386b@nixpkgs.nixlore.dev>
In-Reply-To: <372690@nixpkgs.nixlore.dev>
References: <372690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372690/commits/262f30e9386b8a94566fac7eb7679bc9f8ca8a31
X-GitHub-Login: moenchbohne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskthing/default.nix | 36 ---------------------------
 pkgs/by-name/de/deskthing/package.nix | 36 +++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/de/deskthing/default.nix
 create mode 100644 pkgs/by-name/de/deskthing/package.nix

diff --git a/pkgs/by-name/de/deskthing/default.nix b/pkgs/by-name/de/deskthing/default.nix
deleted file mode 100644
index 1f59e31b3e5c..000000000000
--- a/pkgs/by-name/de/deskthing/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-
-let
-  version = "0.10.3";
-  pname = "deskthing";
-
-  src = fetchurl {
-    url = "https://github.com/ItsRiprod/DeskThing/releases/download/v${version}-beta/deskthing-linux-${version}-setup.AppImage";
-    hash = "sha256-6MX1SeeZu3aLuqHaR94UMGfJ5IcgVSMseCay45no2Ts=";
-  };
-
-  appimageContents = appimageTools.extractType1 { inherit pname src; };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  #extraInstallCommands = ''
-  #  substituteInPlace $out/share/applications/${pname}.desktop \
-  #    --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
-  #'';
-
-  meta = {
-    description = "Configuration tool for the DeskThing";
-    homepage = "https://github.com/ItsRiprod/DeskThing";
-    downloadPage = "https://github.com/ItsRiprod/DeskThing/releases";
-    license = lib.licenses.mit;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ quentin ];
-    mainProgram = "deskthing";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/de/deskthing/package.nix b/pkgs/by-name/de/deskthing/package.nix
new file mode 100644
index 000000000000..1f59e31b3e5c
--- /dev/null
+++ b/pkgs/by-name/de/deskthing/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  version = "0.10.3";
+  pname = "deskthing";
+
+  src = fetchurl {
+    url = "https://github.com/ItsRiprod/DeskThing/releases/download/v${version}-beta/deskthing-linux-${version}-setup.AppImage";
+    hash = "sha256-6MX1SeeZu3aLuqHaR94UMGfJ5IcgVSMseCay45no2Ts=";
+  };
+
+  appimageContents = appimageTools.extractType1 { inherit pname src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  #extraInstallCommands = ''
+  #  substituteInPlace $out/share/applications/${pname}.desktop \
+  #    --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
+  #'';
+
+  meta = {
+    description = "Configuration tool for the DeskThing";
+    homepage = "https://github.com/ItsRiprod/DeskThing";
+    downloadPage = "https://github.com/ItsRiprod/DeskThing/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ quentin ];
+    mainProgram = "deskthing";
+    platforms = [ "x86_64-linux" ];
+  };
+}
