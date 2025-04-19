From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] crossfire-gridarta: init at 2025-04
Date: Sat, 19 Apr 2025 15:37:25 +0000
Message-ID: <400098.patch.2386aba1fdc4@nixpkgs.nixlore.dev>
In-Reply-To: <400098@nixpkgs.nixlore.dev>
References: <400098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400098/commits/2386aba1fdc41f1c3047e7b176127fa47e2efae7
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the editor for Crossfire map and archetype data.
---
 .../by-name/cr/crossfire-gridarta/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cr/crossfire-gridarta/package.nix

diff --git a/pkgs/by-name/cr/crossfire-gridarta/package.nix b/pkgs/by-name/cr/crossfire-gridarta/package.nix
new file mode 100644
index 000000000000..59d274d9774b
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-gridarta/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  makeWrapper,
+  jre,
+  gradle,
+}:
+
+stdenv.mkDerivation rec {
+  name = "crossfire-gridarta";
+  version = "2025-04";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/gridarta/gridarta";
+    rev = "9ff39a63071fc76141117eac97a27c07d312cfb5";
+    hash = "sha256-UotvRJey0SXhKjyKo0L7MiDtqvsBOUcT0315fkAKwb0=";
+  };
+
+  nativeBuildInputs = [
+    jre
+    gradle
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    gradle :src:crossfire:createEditorJar
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/share/java $out/bin
+    cp src/crossfire/build/libs/CrossfireEditor.jar $out/share/java/
+
+    makeWrapper ${jre}/bin/java $out/bin/crossfire-gridarta \
+      --add-flags "-jar $out/share/java/CrossfireEditor.jar" \
+      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=on' \
+      --set _JAVA_AWT_WM_NONREPARENTING 1
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Map and archetype editor for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
