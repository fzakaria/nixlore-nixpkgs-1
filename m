From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libpsl: move to pkgs/by-name and no longer depend on python3
Date: Tue, 24 Sep 2024 13:05:54 +0000
Message-ID: <344209.patch.e6c2be75879c@nixpkgs.nixlore.dev>
In-Reply-To: <344209@nixpkgs.nixlore.dev>
References: <344209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344209/commits/e6c2be75879cbb315dc0e6783707f4e8c87ece65
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpsl/package.nix            | 82 +++++++++++++++++
 pkgs/development/libraries/libpsl/default.nix | 88 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 82 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/li/libpsl/package.nix
 delete mode 100644 pkgs/development/libraries/libpsl/default.nix

diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
new file mode 100644
index 000000000000..afe2f1c7e836
--- /dev/null
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -0,0 +1,82 @@
+{ lib, stdenv
+, fetchurl
+, autoreconfHook
+, docbook_xsl
+, docbook_xml_dtd_43
+, gtk-doc
+, lzip
+, libidn2
+, libunistring
+, libxslt
+, pkg-config
+, python3
+, buildPackages
+, publicsuffix-list
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libpsl";
+  version = "0.21.5";
+
+  src = fetchurl {
+    url = "https://github.com/rockdaboot/libpsl/releases/download/${version}/libpsl-${version}.tar.lz";
+    hash = "sha256-mp9qjG7bplDPnqVUdc0XLdKEhzFoBOnHMgLZdXLNOi0=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xsl
+    docbook_xml_dtd_43
+    gtk-doc
+    lzip
+    pkg-config
+    libxslt
+  ];
+
+  buildInputs = [
+    libidn2
+    libunistring
+    libxslt
+  ];
+
+  propagatedBuildInputs = [
+    publicsuffix-list
+  ];
+
+  preAutoreconf = ''
+    gtkdocize
+  '';
+
+  configureFlags = [
+    # "--enable-gtk-doc"
+    "--enable-man"
+    "--with-psl-distfile=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+    "--with-psl-file=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+    "--with-psl-testfile=${publicsuffix-list}/share/publicsuffix/test_psl.txt"
+    "PYTHON=${lib.getExe buildPackages.python3}"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "C library for the Publix Suffix List";
+    longDescription = ''
+      libpsl is a C library for the Publix Suffix List (PSL). A "public suffix"
+      is a domain name under which Internet users can directly register own
+      names. Browsers and other web clients can use it to avoid privacy-leaking
+      "supercookies" and "super domain" certificates, for highlighting parts of
+      the domain in a user interface or sorting domain lists by site.
+    '';
+    homepage = "https://rockdaboot.github.io/libpsl/";
+    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${version}/NEWS";
+    license = licenses.mit;
+    maintainers = [ maintainers.c0bw3b ];
+    mainProgram = "psl";
+    platforms = platforms.unix ++ platforms.windows;
+    pkgConfigModules = [ "libpsl" ];
+  };
+}
diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
deleted file mode 100644
index 1659a55cb4ef..000000000000
--- a/pkgs/development/libraries/libpsl/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, autoreconfHook
-, docbook_xsl
-, docbook_xml_dtd_43
-, gtk-doc
-, lzip
-, libidn2
-, libunistring
-, libxslt
-, pkg-config
-, python3
-, buildPackages
-, publicsuffix-list
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libpsl";
-  version = "0.21.5";
-
-  src = fetchurl {
-    url = "https://github.com/rockdaboot/libpsl/releases/download/${version}/libpsl-${version}.tar.lz";
-    hash = "sha256-mp9qjG7bplDPnqVUdc0XLdKEhzFoBOnHMgLZdXLNOi0=";
-  };
-
-  outputs = [ "out" "dev" ]
-    # bin/psl-make-dafsa brings a large runtime closure through python3
-    ++ lib.optional (!stdenv.hostPlatform.isStatic) "bin";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    docbook_xsl
-    docbook_xml_dtd_43
-    gtk-doc
-    lzip
-    pkg-config
-    libxslt
-  ];
-
-  buildInputs = [
-    libidn2
-    libunistring
-    libxslt
-  ] ++ lib.optional (!stdenv.hostPlatform.isStatic) python3;
-
-  propagatedBuildInputs = [
-    publicsuffix-list
-  ];
-
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-    patchShebangs src/psl-make-dafsa
-  '';
-
-  preAutoreconf = ''
-    gtkdocize
-  '';
-
-  configureFlags = [
-    # "--enable-gtk-doc"
-    "--enable-man"
-    "--with-psl-distfile=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
-    "--with-psl-file=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
-    "--with-psl-testfile=${publicsuffix-list}/share/publicsuffix/test_psl.txt"
-    "PYTHON=${lib.getExe buildPackages.python3}"
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "C library for the Publix Suffix List";
-    longDescription = ''
-      libpsl is a C library for the Publix Suffix List (PSL). A "public suffix"
-      is a domain name under which Internet users can directly register own
-      names. Browsers and other web clients can use it to avoid privacy-leaking
-      "supercookies" and "super domain" certificates, for highlighting parts of
-      the domain in a user interface or sorting domain lists by site.
-    '';
-    homepage = "https://rockdaboot.github.io/libpsl/";
-    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${version}/NEWS";
-    license = licenses.mit;
-    maintainers = [ maintainers.c0bw3b ];
-    mainProgram = "psl";
-    platforms = platforms.unix ++ platforms.windows;
-    pkgConfigModules = [ "libpsl" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2743dd522693..3c105c760a25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21718,8 +21718,6 @@ with pkgs;
 
   libpseudo = callPackage ../development/libraries/libpseudo { };
 
-  libpsl = callPackage ../development/libraries/libpsl { };
-
   libpst = callPackage ../development/libraries/libpst { };
 
   libptytty = callPackage ../development/libraries/libptytty { };
