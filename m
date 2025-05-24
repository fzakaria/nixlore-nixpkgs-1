From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kohighlights: init at 2.3.1.0
Date: Sat, 24 May 2025 02:43:13 +0000
Message-ID: <410382.patch.8d895d4eebf4@nixpkgs.nixlore.dev>
In-Reply-To: <410382@nixpkgs.nixlore.dev>
References: <410382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410382/commits/8d895d4eebf42aa3279a36b3cf7d893d02d847e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fba69e6eafbccff9f1ff54f24fc15da45bb6521)
---
 pkgs/by-name/ko/kohighlights/package.nix | 80 ++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ko/kohighlights/package.nix

diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
new file mode 100644
index 000000000000..857cbfe405d2
--- /dev/null
+++ b/pkgs/by-name/ko/kohighlights/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  python3,
+  python3Packages,
+  qt5,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "kohighlights";
+  version = "2.3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "noembryo";
+    repo = "KoHighlights";
+    tag = "v${version}";
+    hash = "sha256-JxUVv2gq/AcNbikF5ix1KjbCILW3fQ1PBKMlrJH3lsk=";
+  };
+
+  dontWrapPythonPrograms = true;
+  dontBuild = true;
+  format = "other";
+
+  buildInputs =
+    [
+      qt5.qtbase
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+      qt5.qtwayland
+    ];
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dependencies = with python3Packages; [
+    pyside2
+    beautifulsoup4
+    packaging
+    requests
+    future
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "kohighlights";
+      desktopName = "KoHighlights";
+      exec = meta.mainProgram;
+      comment = meta.description;
+      categories = [ "Utility" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/KoHighlights
+    cp -r * $out/share/KoHighlights
+    makeWrapper ${python3.interpreter} $out/bin/KoHighlights \
+      --add-flags "$out/share/KoHighlights/main.py" \
+      --set PYTHONPATH "${python3Packages.makePythonPath dependencies}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Utility for viewing and/or exporting KOReader's highlights";
+    homepage = "https://github.com/noembryo/KoHighlights";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dtomvan ];
+    mainProgram = "KoHighlights";
+    platforms = lib.platforms.all;
+  };
+}
