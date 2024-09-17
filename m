From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] adcli: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:24 +0000
Message-ID: <342625.patch.417bc18feb28@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/417bc18feb28c65e28b8ed91cab06a9f4754f779
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adcli/package.nix        | 75 ++++++++++++++++++++++++
 pkgs/os-specific/linux/adcli/default.nix | 71 ----------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 75 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ad/adcli/package.nix
 delete mode 100644 pkgs/os-specific/linux/adcli/default.nix

diff --git a/pkgs/by-name/ad/adcli/package.nix b/pkgs/by-name/ad/adcli/package.nix
new file mode 100644
index 000000000000..6ca3445c88a4
--- /dev/null
+++ b/pkgs/by-name/ad/adcli/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  cyrus_sasl,
+  docbook_xml_dtd_43,
+  docbook_xsl,
+  fetchFromGitLab,
+  libkrb5,
+  libxslt,
+  openldap,
+  pkg-config,
+  util-linux,
+  xmlto,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "adcli";
+  version = "0.9.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "realmd";
+    repo = "adcli";
+    rev = version;
+    hash = "sha256-dipNKlIdc1DpXLg/YJjUxZlNoMFy+rt8Y/+AfWFA4dE=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xsl
+    pkg-config
+    util-linux
+    xmlto
+  ];
+
+  buildInputs = [
+    cyrus_sasl
+    libkrb5
+    libxslt
+    openldap
+  ];
+
+  configureFlags = [ "--disable-debug" ];
+
+  postPatch = ''
+    substituteInPlace tools/Makefile.am \
+      --replace-fail 'sbin_PROGRAMS' 'bin_PROGRAMS'
+
+    substituteInPlace doc/Makefile.am \
+      --replace-fail 'http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl' \
+                     '${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl'
+
+    function patch_docbook() {
+      substituteInPlace $1 \
+        --replace-fail "http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd" \
+                       "${docbook_xml_dtd_43}/xml/dtd/docbook/docbookx.dtd"
+    }
+    patch_docbook doc/adcli.xml
+    patch_docbook doc/adcli-devel.xml
+    patch_docbook doc/adcli-docs.xml
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.freedesktop.org/software/realmd/adcli/adcli.html";
+    description = "Helper library and tools for Active Directory client operations";
+    mainProgram = "adcli";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [
+      SohamG
+      anthonyroussel
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
deleted file mode 100644
index 2f81c12977dc..000000000000
--- a/pkgs/os-specific/linux/adcli/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, openldap
-, libkrb5
-, libxslt
-, autoreconfHook
-, pkg-config
-, cyrus_sasl
-, util-linux
-, xmlto
-, docbook_xsl
-, docbook_xml_dtd_43
-}:
-
-stdenv.mkDerivation rec {
-  pname = "adcli";
-  version = "0.9.2";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "realmd";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-dipNKlIdc1DpXLg/YJjUxZlNoMFy+rt8Y/+AfWFA4dE=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    docbook_xsl
-    util-linux
-    xmlto
-  ];
-
-  buildInputs = [
-    openldap
-    libkrb5
-    libxslt
-    cyrus_sasl
-  ];
-
-  configureFlags = [ "--disable-debug" ];
-
-  postPatch = ''
-    substituteInPlace tools/Makefile.am \
-      --replace 'sbin_PROGRAMS' 'bin_PROGRAMS'
-
-    substituteInPlace doc/Makefile.am \
-        --replace 'http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl' \
-                  '${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl'
-
-    function patch_docbook() {
-      substituteInPlace $1 \
-        --replace "http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd" \
-                  "${docbook_xml_dtd_43}/xml/dtd/docbook/docbookx.dtd"
-    }
-    patch_docbook doc/adcli.xml
-    patch_docbook doc/adcli-devel.xml
-    patch_docbook doc/adcli-docs.xml
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.freedesktop.org/software/realmd/adcli/adcli.html";
-    description = "Helper library and tools for Active Directory client operations";
-    mainProgram = "adcli";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ SohamG anthonyroussel ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf9a34b10c0c..b743ce995bf7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -227,8 +227,6 @@ with pkgs;
 
   quickgui = callPackage ../applications/virtualization/quickgui { };
 
-  adcli = callPackage ../os-specific/linux/adcli { };
-
   alda = callPackage ../development/interpreters/alda { };
 
   align = callPackage ../tools/text/align { };
