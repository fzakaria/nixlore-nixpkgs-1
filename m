From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cavalcade: init at 0.8
Date: Fri, 26 Jul 2024 05:00:32 +0000
Message-ID: <330067.patch.f1e0916d3008@nixpkgs.nixlore.dev>
In-Reply-To: <330067@nixpkgs.nixlore.dev>
References: <330067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330067/commits/f1e0916d30089d9c35a0ae6d33711cf782521a69
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cavalcade/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ca/cavalcade/package.nix

diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
new file mode 100644
index 000000000000..f5cf8e667152
--- /dev/null
+++ b/pkgs/by-name/ca/cavalcade/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gtk3,
+  cava,
+  gst_all_1,
+  gobject-introspection,
+  wrapGAppsHook3,
+  copyDesktopItems,
+  makeDesktopItem,
+  fetchurl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cavalcade";
+  version = "0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "worron";
+    repo = "cavalcade";
+    rev = "refs/tags/${version}";
+    hash = "sha256-VyWOPNidN0+pfuxsgPWq6lI5gXQsiRpmYjQYjZW6i9w=";
+  };
+
+  postPatch = ''
+    substituteInPlace cavalcade/cava.py \
+      --replace-fail '"cava"' '"${cava}/bin/cava"'
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    gst-python
+    pillow
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    copyDesktopItems
+    gobject-introspection
+    gst_all_1.gstreamer
+  ];
+
+  buildInputs = [ gtk3 ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Cavalcade";
+      type = "Application";
+      exec = "cavalcade";
+      icon = fetchurl {
+        url = "https://raw.githubusercontent.com/worron/cavalcade/68ba5a2b2effd1c46b0568f4a27852689c2cdf32/desktop/cavalcade.svg";
+        hash = "sha256-GJR5kUmSnFG6dE+o2UWKaHmiKPZNDGZZqXCIP8o883M=";
+      };
+      comment = "CAVA GUI";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "GTK"
+      ];
+      desktopName = "Cavalcade";
+    })
+  ];
+
+  meta = {
+    description = "Python wrapper for C.A.V.A. utility with a GUI";
+    homepage = "https://github.com/worron/cavalcade";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
