From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gdbm_1_13: init at 1.13
Date: Sun, 13 Jul 2025 19:39:22 +0000
Message-ID: <424900.patch.f736cdd72f62@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/f736cdd72f62e1123fe25acec50af414e82eba16
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit re-introduces a legacy version of gdbm, which is required as a dependency for the Intel oneAPI Base/HPC Toolkits.

The package is based off of the one from commit
 99932a894f560d903e65229e157275ec9a5ee94c
with minor changes such as changing `name` to `pname` and `version` and
assigning myself as maintainer.
Most notably, a small patch was required for compiling on GCC versions
newer than 10.

View the original file here: https://github.com/NixOS/nixpkgs/blob/99932a894f560d903e65229e157275ec9a5ee94c/pkgs/development/libraries/gdbm/default.nix
---
 pkgs/by-name/gd/gdbm/1.13.nix   | 80 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdbm/1.13.nix

diff --git a/pkgs/by-name/gd/gdbm/1.13.nix b/pkgs/by-name/gd/gdbm/1.13.nix
new file mode 100644
index 000000000000..412aad3c2401
--- /dev/null
+++ b/pkgs/by-name/gd/gdbm/1.13.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+let
+  pname = "gdbm";
+  version = "1.13";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "mirror://gnu/gdbm/${pname}-${version}.tar.gz";
+    sha256 = "0lx201q20dvc70f8a3c9s7s18z15inlxvbffph97ngvrgnyjq9cx";
+  };
+
+  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
+
+  # Linking static stubs on cygwin requires correct ordering.
+  # Consider upstreaming this.
+
+  # Disable dbmfetch03.at test because it depends on unlink()
+  # failing on a link in a chmod -w directory, which cygwin
+  # apparently allows.
+  postPatch =
+    lib.optionalString stdenv.buildPlatform.isCygwin ''
+      substituteInPlace tests/Makefile.in --replace-fail \
+        '_LDADD = ../src/libgdbm.la ../compat/libgdbm_compat.la' \
+        '_LDADD = ../compat/libgdbm_compat.la ../src/libgdbm.la'
+      substituteInPlace tests/testsuite.at --replace-fail \
+        'm4_include([dbmfetch03.at])' ""
+    ''
+    + ''
+      # GCC>10 fix, see here: https://bugs.gentoo.org/705898
+      substituteInPlace src/parseopt.c \
+        --replace-fail "char *parseopt_program_doc;" "extern char *parseopt_program_doc;" \
+        --replace-fail "char *parseopt_program_args;" "extern char *parseopt_program_args;"
+    '';
+  configureFlags = [ "--enable-libgdbm-compat" ];
+
+  postInstall = ''
+    # create symlinks for compatibility
+    install -dm755 $out/include/gdbm
+    (
+      cd $out/include/gdbm
+      ln -s ../gdbm.h gdbm.h
+      ln -s ../ndbm.h ndbm.h
+      ln -s ../dbm.h  dbm.h
+    )
+  '';
+
+  meta = {
+    description = "GNU dbm key/value database library";
+
+    longDescription = ''
+      GNU dbm (or GDBM, for short) is a library of database functions that
+              use extensible hashing and work similar to the standard UNIX dbm.
+              These routines are provided to a programmer needing to create and
+              manipulate a hashed database.
+
+              The basic use of GDBM is to store key/data pairs in a data file.
+              Each key must be unique and each key is paired with only one data
+              item.
+
+              The library provides primitives for storing key/data pairs,
+              searching and retrieving the data by its key and deleting a key
+              along with its data.  It also support sequential iteration over all
+              key/data pairs in a database.
+
+              For compatibility with programs using old UNIX dbm function, the
+              package also provides traditional dbm and ndbm interfaces.
+    '';
+
+    homepage = "http://www.gnu.org/software/gdbm/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.blenderfreaky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc3e6b459846..9f06b87b3923 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2622,6 +2622,8 @@ with pkgs;
 
   gparted-full = gparted.override { withAllTools = true; };
 
+  gdbm_1_13 = callPackage ../by-name/gd/gdbm/1.13.nix { };
+
   gdown = with python3Packages; toPythonApplication gdown;
 
   gpt4all-cuda = gpt4all.override {
