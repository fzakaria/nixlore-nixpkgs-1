From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs: add enablePyzfs option to build the pyzfs Python bindings
Date: Mon, 04 Mar 2024 01:15:56 +0000
Message-ID: <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135/commits/fe0f5b9b95dcf57418b2f2c835d6831ef7041a53
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyzfs exposes the libzfs_core API to Python. Upstream only builds it as
part of the main autotools build, from templated sources, so build it
from the ZFS derivation itself when enablePyzfs is set.

The cffi bindings dlopen libzfs_core and libnvpair by bare name, which
would not resolve when the module is used from a Python environment;
point them at the libraries in $out instead.

The option is off by default, so the zfs derivations are unchanged.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/os-specific/linux/zfs/generic.nix        | 31 ++++++++++++++++---
 .../zfs/pyzfs-dlopen-absolute-path.patch      | 16 ++++++++++
 2 files changed, 42 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zfs/pyzfs-dlopen-absolute-path.patch

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 24bf03b6da0e..e2b064493a44 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -17,7 +17,7 @@ let
       bashNonInteractive,
       zlib,
       libuuid,
-      python3,
+      python3Packages,
       attr,
       openssl,
       libtirpc,
@@ -38,6 +38,9 @@ let
       kernel ? null,
       kernelModuleMakeFlags ? [ ],
       enablePython ? true,
+      # Build and install the pyzfs Python bindings for libzfs_core.
+      # Exposed as python3Packages.pyzfs_*.
+      enablePyzfs ? false,
       ...
     }@outerArgs:
 
@@ -75,6 +78,7 @@ let
         "user"
         "all"
       ];
+      buildPyzfs = buildUser && enablePython && enablePyzfs;
       kernelIsCompatible =
         kernel:
         (lib.versionAtLeast kernel.version kernelMinSupportedMajorMinor)
@@ -100,7 +104,7 @@ let
         inherit rev hash;
       };
 
-      patches = extraPatches;
+      patches = extraPatches ++ optionals buildPyzfs [ ./pyzfs-dlopen-absolute-path.patch ];
 
       postPatch =
         optionalString buildKernel ''
@@ -152,6 +156,9 @@ let
             --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
               "bashcompletiondir=$out/share/bash-completion/completions"
         ''
+        + optionalString buildPyzfs ''
+          substituteInPlace ./contrib/pyzfs/libzfs_core/bindings/__init__.py --subst-var out
+        ''
         + lib.optionalString (lib.versionOlder version "2.4.0") ''
           substituteInPlace ./cmd/arc_summary --replace-fail "/sbin/modinfo" "modinfo"
         ''
@@ -175,7 +182,8 @@ let
       ++ optionals buildUser [
         pkg-config
         udevCheckHook
-      ];
+      ]
+      ++ optionals buildPyzfs [ python3Packages.pythonImportsCheckHook ];
       buildInputs =
         optionals buildUser [
           zlib
@@ -187,7 +195,12 @@ let
           openssl
           curl
         ]
-        ++ optional (buildUser && enablePython) python3;
+        ++ optionals (buildUser && enablePython) [ python3Packages.python ]
+        ++ optionals buildPyzfs [
+          python3Packages.packaging
+          python3Packages.setuptools
+        ];
+      propagatedBuildInputs = optionals buildPyzfs [ python3Packages.cffi ];
 
       # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
       env.NIX_CFLAGS_LINK = "-lgcc_s";
@@ -201,7 +214,7 @@ let
       configureFlags = [
         "--with-config=${configFile}"
         "--with-tirpc=1"
-        (lib.withFeatureAs (buildUser && enablePython) "python" python3.interpreter)
+        (lib.withFeatureAs (buildUser && enablePython) "python" python3Packages.python.interpreter)
       ]
       ++ optional enableUnsupportedExperimentalKernel "--enable-linux-experimental"
       ++ optionals buildUser [
@@ -217,6 +230,7 @@ let
         "--enable-systemd"
         "--enable-pam"
       ]
+      ++ optionals buildPyzfs [ "--enable-pyzfs" ]
       ++ optionals buildKernel (
         [
           "--with-linux=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
@@ -233,6 +247,8 @@ let
 
       doInstallCheck = true;
 
+      ${if buildPyzfs then "pythonImportsCheck" else null} = [ "libzfs_core" ];
+
       installFlags = [
         "sysconfdir=\${out}/etc"
         "DEFAULT_INITCONF_DIR=\${out}/default"
@@ -245,6 +261,11 @@ let
         if [ -z "$enableParallelBuilding" ]; then
           export TEST_JOBS=1
         fi
+      ''
+      + optionalString buildPyzfs ''
+        # Otherwise, the contrib/pyzfs Makefile will attempt to install into the
+        # site-packages in the Python interpreter's derivation:
+        export PYTHON_SITE_PKG="$out/${python3Packages.python.sitePackages}"
       '';
 
       # Enabling BTF causes zfs to be build with debug symbols.
diff --git a/pkgs/os-specific/linux/zfs/pyzfs-dlopen-absolute-path.patch b/pkgs/os-specific/linux/zfs/pyzfs-dlopen-absolute-path.patch
new file mode 100644
index 000000000000..c7b8816436c3
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/pyzfs-dlopen-absolute-path.patch
@@ -0,0 +1,16 @@
+The libzfs_core and libnvpair shared libraries are not copied into the Python
+package, so dlopen them from the ZFS installation by absolute path.
+
+--- a/contrib/pyzfs/libzfs_core/bindings/__init__.py
++++ b/contrib/pyzfs/libzfs_core/bindings/__init__.py
+@@ -41,7 +41,9 @@ def _setup_cffi():
+             if self._lib is None:
+                 with self._lock:
+                     if self._lib is None:
+-                        self._lib = self._ffi.dlopen(self._libname)
++                        self._lib = self._ffi.dlopen(
++                            "@out@/lib/lib" + self._libname + ".so"
++                        )
+
+             return getattr(self._lib, name)
+
