From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] liberasurecode: migrate to pkgs/by-name
Date: Sun, 01 Sep 2024 19:45:45 +0000
Message-ID: <338883.patch.c3bda7ebcb79@nixpkgs.nixlore.dev>
In-Reply-To: <338883@nixpkgs.nixlore.dev>
References: <338883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338883/commits/c3bda7ebcb79fabc637461755654b3451878c39c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/liberasurecode/default.nix           | 65 -------------------
 pkgs/by-name/li/liberasurecode/package.nix    | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/misc/liberasurecode/default.nix
 create mode 100644 pkgs/by-name/li/liberasurecode/package.nix

diff --git a/pkgs/applications/misc/liberasurecode/default.nix b/pkgs/applications/misc/liberasurecode/default.nix
deleted file mode 100644
index e501324ecee5..000000000000
--- a/pkgs/applications/misc/liberasurecode/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  doxygen,
-  fetchFromGitHub,
-  installShellFiles,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "liberasurecode";
-  version = "1.6.3";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "openstack";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-HCp+FQ9nq4twk6FtfKhzT80wXXJbvG+clrDO2/9ATpU=";
-  };
-
-  postPatch = ''
-    substituteInPlace doc/doxygen.cfg.in \
-      --replace "GENERATE_MAN           = NO" "GENERATE_MAN           = YES"
-
-    substituteInPlace Makefile.am src/Makefile.am \
-      --replace "-Werror" ""
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    doxygen
-    installShellFiles
-  ];
-
-  buildInputs = [ zlib ];
-
-  configureFlags = [
-    "--disable-werror"
-    "--enable-doxygen"
-  ];
-
-  postInstall = ''
-    # remove useless man pages about directories
-    rm doc/man/man*/_*
-    installManPage doc/man/man*/*
-
-    moveToOutput share/liberasurecode/ $doc
-  '';
-
-  checkTarget = "test";
-
-  meta = with lib; {
-    description = "Erasure Code API library written in C with pluggable Erasure Code backends";
-    homepage = "https://github.com/openstack/liberasurecode";
-    license = licenses.bsd2;
-    maintainers = teams.openstack.members;
-  };
-}
diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
new file mode 100644
index 000000000000..e501324ecee5
--- /dev/null
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  doxygen,
+  fetchFromGitHub,
+  installShellFiles,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liberasurecode";
+  version = "1.6.3";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-HCp+FQ9nq4twk6FtfKhzT80wXXJbvG+clrDO2/9ATpU=";
+  };
+
+  postPatch = ''
+    substituteInPlace doc/doxygen.cfg.in \
+      --replace "GENERATE_MAN           = NO" "GENERATE_MAN           = YES"
+
+    substituteInPlace Makefile.am src/Makefile.am \
+      --replace "-Werror" ""
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    doxygen
+    installShellFiles
+  ];
+
+  buildInputs = [ zlib ];
+
+  configureFlags = [
+    "--disable-werror"
+    "--enable-doxygen"
+  ];
+
+  postInstall = ''
+    # remove useless man pages about directories
+    rm doc/man/man*/_*
+    installManPage doc/man/man*/*
+
+    moveToOutput share/liberasurecode/ $doc
+  '';
+
+  checkTarget = "test";
+
+  meta = with lib; {
+    description = "Erasure Code API library written in C with pluggable Erasure Code backends";
+    homepage = "https://github.com/openstack/liberasurecode";
+    license = licenses.bsd2;
+    maintainers = teams.openstack.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 322d2cf6b766..d5fb30beb1d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19925,8 +19925,6 @@ with pkgs;
 
   libesmtp = callPackage ../development/libraries/libesmtp { };
 
-  liberasurecode = callPackage ../applications/misc/liberasurecode { };
-
   example-robot-data = callPackage ../development/libraries/example-robot-data { };
 
   exiv2 = callPackage ../development/libraries/exiv2 { };
