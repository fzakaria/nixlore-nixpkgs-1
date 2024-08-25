From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libbytesize: migrate to by-name
Date: Sun, 25 Aug 2024 15:24:06 +0000
Message-ID: <337267.patch.e8c134f783a9@nixpkgs.nixlore.dev>
In-Reply-To: <337267@nixpkgs.nixlore.dev>
References: <337267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337267/commits/e8c134f783a909edfdc673938c9559c5f4eadb95
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbytesize/package.nix       | 57 +++++++++++++++++++
 .../libraries/libbytesize/default.nix         | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/li/libbytesize/package.nix
 delete mode 100644 pkgs/development/libraries/libbytesize/default.nix

diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
new file mode 100644
index 000000000000..f0af39cc8810
--- /dev/null
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, docbook_xml_dtd_43
+, docbook_xsl
+, gettext
+, gmp
+, gtk-doc
+, libxslt
+, mpfr
+, pcre2
+, pkg-config
+, python3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbytesize";
+  version = "2.10";
+
+  src = fetchFromGitHub {
+    owner = "storaged-project";
+    repo = "libbytesize";
+    rev = finalAttrs.version;
+    hash = "sha256-IPBoYcnSQ1/ws3mzPUXxgbetZkXRWrGhtakXaVVFb6U=";
+  };
+
+  outputs = [ "out" "dev" "devdoc" "man" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xml_dtd_43
+    docbook_xsl
+    gettext
+    gtk-doc
+    libxslt
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    gmp
+    mpfr
+    pcre2
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/storaged-project/libbytesize";
+    description = "Tiny library providing a C 'class' for working with arbitrary big sizes in bytes";
+    mainProgram = "bscalc";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/libraries/libbytesize/default.nix b/pkgs/development/libraries/libbytesize/default.nix
deleted file mode 100644
index f0af39cc8810..000000000000
--- a/pkgs/development/libraries/libbytesize/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, docbook_xml_dtd_43
-, docbook_xsl
-, gettext
-, gmp
-, gtk-doc
-, libxslt
-, mpfr
-, pcre2
-, pkg-config
-, python3
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libbytesize";
-  version = "2.10";
-
-  src = fetchFromGitHub {
-    owner = "storaged-project";
-    repo = "libbytesize";
-    rev = finalAttrs.version;
-    hash = "sha256-IPBoYcnSQ1/ws3mzPUXxgbetZkXRWrGhtakXaVVFb6U=";
-  };
-
-  outputs = [ "out" "dev" "devdoc" "man" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    docbook_xml_dtd_43
-    docbook_xsl
-    gettext
-    gtk-doc
-    libxslt
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    gmp
-    mpfr
-    pcre2
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://github.com/storaged-project/libbytesize";
-    description = "Tiny library providing a C 'class' for working with arbitrary big sizes in bytes";
-    mainProgram = "bscalc";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86ab62a60c81..45d31c3d5cb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21167,8 +21167,6 @@ with pkgs;
 
   libbs2b = callPackage ../development/libraries/audio/libbs2b { };
 
-  libbytesize = callPackage ../development/libraries/libbytesize { };
-
   libcaca = callPackage ../development/libraries/libcaca { };
 
   libcacard = callPackage ../development/libraries/libcacard { };
