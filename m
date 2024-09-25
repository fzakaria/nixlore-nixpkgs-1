From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bibletime: migrate to by-name
Date: Wed, 25 Sep 2024 23:15:51 +0000
Message-ID: <344546.patch.b38bd06347fd@nixpkgs.nixlore.dev>
In-Reply-To: <344546@nixpkgs.nixlore.dev>
References: <344546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344546/commits/b38bd06347fda29a5060d3e6a2dfae05f9f81d47
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bibletime/default.nix | 66 --------------------
 pkgs/by-name/bi/bibletime/package.nix        | 66 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/misc/bibletime/default.nix
 create mode 100644 pkgs/by-name/bi/bibletime/package.nix

diff --git a/pkgs/applications/misc/bibletime/default.nix b/pkgs/applications/misc/bibletime/default.nix
deleted file mode 100644
index 619bca65ed0a..000000000000
--- a/pkgs/applications/misc/bibletime/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, docbook_xml_dtd_45
-, pkg-config
-, boost
-, clucene_core_2
-, docbook_xsl_ns
-, perlPackages
-, sword
-, qt5
-}:
-
-let
-  inherit (qt5) qtbase qtsvg qttools wrapQtAppsHook;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bibletime";
-  version = "3.0.3";
-
-  src = fetchFromGitHub {
-    owner = "bibletime";
-    repo = "bibletime";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-4O8F5/EyoJFJBEWOAs9lzN3TKuu/CEdKfPaOF8gNqps=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    docbook_xml_dtd_45
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    clucene_core_2
-    perlPackages.Po4a
-    qtbase
-    qtsvg
-    qttools
-    sword
-  ];
-
-  preConfigure = ''
-    export CLUCENE_HOME=${clucene_core_2};
-    export SWORD_HOME=${sword};
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_HOWTO_PDF=OFF"
-    "-DBUILD_HANDBOOK_PDF=OFF"
-    "-DBT_DOCBOOK_XSL_HTML_CHUNK_XSL=${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl"
-    "-DBT_DOCBOOK_XSL_PDF_DOCBOOK_XSL=${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl"
-  ];
-
-  meta = with lib; {
-    homepage = "http://www.bibletime.info/";
-    description = "Powerful cross platform Bible study tool";
-    mainProgram = "bibletime";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
new file mode 100644
index 000000000000..619bca65ed0a
--- /dev/null
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, docbook_xml_dtd_45
+, pkg-config
+, boost
+, clucene_core_2
+, docbook_xsl_ns
+, perlPackages
+, sword
+, qt5
+}:
+
+let
+  inherit (qt5) qtbase qtsvg qttools wrapQtAppsHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bibletime";
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "bibletime";
+    repo = "bibletime";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4O8F5/EyoJFJBEWOAs9lzN3TKuu/CEdKfPaOF8gNqps=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    docbook_xml_dtd_45
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    clucene_core_2
+    perlPackages.Po4a
+    qtbase
+    qtsvg
+    qttools
+    sword
+  ];
+
+  preConfigure = ''
+    export CLUCENE_HOME=${clucene_core_2};
+    export SWORD_HOME=${sword};
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_HOWTO_PDF=OFF"
+    "-DBUILD_HANDBOOK_PDF=OFF"
+    "-DBT_DOCBOOK_XSL_HTML_CHUNK_XSL=${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl"
+    "-DBT_DOCBOOK_XSL_PDF_DOCBOOK_XSL=${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl"
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.bibletime.info/";
+    description = "Powerful cross platform Bible study tool";
+    mainProgram = "bibletime";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7030807d8235..094dd318bdde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28573,8 +28573,6 @@ with pkgs;
 
   bfcal = libsForQt5.callPackage ../applications/misc/bfcal { };
 
-  bibletime = callPackage ../applications/misc/bibletime { };
-
   bino3d = qt6Packages.callPackage ../applications/video/bino3d { };
 
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee { };
