From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyunbound: migrate to python-modules and build with buildPythonPackage
Date: Wed, 19 Jun 2024 08:21:22 +0000
Message-ID: <320965.patch.1fef68b06540@nixpkgs.nixlore.dev>
In-Reply-To: <320965@nixpkgs.nixlore.dev>
References: <320965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320965/commits/1fef68b065403f0b7db29016e52a164dd4552863
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyunbound/default.nix      | 70 ++++++++++++++++++
 pkgs/tools/networking/unbound/python.nix      | 71 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 71 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyunbound/default.nix
 delete mode 100644 pkgs/tools/networking/unbound/python.nix

diff --git a/pkgs/development/python-modules/pyunbound/default.nix b/pkgs/development/python-modules/pyunbound/default.nix
new file mode 100644
index 000000000000..a5d33cbfa440
--- /dev/null
+++ b/pkgs/development/python-modules/pyunbound/default.nix
@@ -0,0 +1,70 @@
+{ lib, buildPythonPackage, unbound, openssl, expat, libevent, swig, python, stdenv }:
+
+buildPythonPackage rec {
+  pname = "pyunbound";
+  inherit (unbound) version src;
+  pyproject = false; # Built with configure script
+
+  patches = unbound.patches or null;
+
+  nativeBuildInputs = [ swig ];
+
+  buildInputs = [ openssl expat libevent python ];
+
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace "\$(DESTDIR)\$(PYTHON_SITE_PKG)" "$out/${python.sitePackages}" \
+      --replace "\$(LIBTOOL) --mode=install cp _unbound.la" "cp _unbound.la"
+  '';
+
+  preConfigure = "export PYTHON_VERSION=${python.pythonVersion}";
+
+  configureFlags = [
+    "--with-ssl=${openssl.dev}"
+    "--with-libexpat=${expat.dev}"
+    "--with-libevent=${libevent.dev}"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--sbindir=\${out}/bin"
+    "--enable-pie"
+    "--enable-relro-now"
+    "--with-pyunbound"
+    "DESTDIR=$out"
+    "PREFIX="
+  ];
+
+  preInstall = ''
+    mkdir -p $out/${python.sitePackages} $out/etc/${pname}
+    cp .libs/_unbound.so .libs/libunbound.so* $out/${python.sitePackages}
+    substituteInPlace _unbound.la \
+      --replace "-L.libs $PWD/libunbound.la" "-L$out/${python.sitePackages}"
+  '';
+
+  installFlags = [
+    "configfile=\${out}/etc/unbound/unbound.conf"
+    "pyunbound-install"
+    "lib"
+  ];
+
+  # All we want is the Unbound Python module
+  postInstall = ''
+    # Generate the built in root anchor and root key and store these in a logical place
+    # to be used by tools depending only on the Python module
+    $out/bin/unbound-anchor -l | head -1 > $out/etc/${pname}/root.anchor
+    $out/bin/unbound-anchor -l | tail --lines=+2 - > $out/etc/${pname}/root.key
+    # We don't need anything else
+    rm -r $out/bin $out/share $out/include $out/etc/unbound
+  ''
+  # patchelf is only available on Linux and no patching is needed on darwin
+  + lib.optionalString stdenv.isLinux ''
+    patchelf --replace-needed libunbound.so.8 $out/${python.sitePackages}/libunbound.so.8 $out/${python.sitePackages}/_unbound.so
+  '';
+
+  meta = with lib; {
+    description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
+    license = licenses.bsd3;
+    homepage = "https://www.unbound.net";
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
deleted file mode 100644
index 94f2374d904d..000000000000
--- a/pkgs/tools/networking/unbound/python.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib, stdenv, unbound, openssl, expat, libevent, swig, pythonPackages }:
-
-let
-  inherit (pythonPackages) python;
-in
-stdenv.mkDerivation rec {
-  pname = "pyunbound";
-  inherit (unbound) version src;
-  patches = unbound.patches or null;
-
-  nativeBuildInputs = [ swig ];
-
-  buildInputs = [ openssl expat libevent python ];
-
-  postPatch = ''
-    substituteInPlace Makefile.in \
-      --replace "\$(DESTDIR)\$(PYTHON_SITE_PKG)" "$out/${python.sitePackages}" \
-      --replace "\$(LIBTOOL) --mode=install cp _unbound.la" "cp _unbound.la"
-  '';
-
-  preConfigure = "export PYTHON_VERSION=${python.pythonVersion}";
-
-  configureFlags = [
-    "--with-ssl=${openssl.dev}"
-    "--with-libexpat=${expat.dev}"
-    "--with-libevent=${libevent.dev}"
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--sbindir=\${out}/bin"
-    "--enable-pie"
-    "--enable-relro-now"
-    "--with-pyunbound"
-    "DESTDIR=$out"
-    "PREFIX="
-  ];
-
-  preInstall = ''
-    mkdir -p $out/${python.sitePackages} $out/etc/${pname}
-    cp .libs/_unbound.so .libs/libunbound.so* $out/${python.sitePackages}
-    substituteInPlace _unbound.la \
-      --replace "-L.libs $PWD/libunbound.la" "-L$out/${python.sitePackages}"
-  '';
-
-  installFlags = [
-    "configfile=\${out}/etc/unbound/unbound.conf"
-    "pyunbound-install"
-    "lib"
-  ];
-
-  # All we want is the Unbound Python module
-  postInstall = ''
-    # Generate the built in root anchor and root key and store these in a logical place
-    # to be used by tools depending only on the Python module
-    $out/bin/unbound-anchor -l | head -1 > $out/etc/${pname}/root.anchor
-    $out/bin/unbound-anchor -l | tail --lines=+2 - > $out/etc/${pname}/root.key
-    # We don't need anything else
-    rm -r $out/bin $out/share $out/include $out/etc/unbound
-  ''
-  # patchelf is only available on Linux and no patching is needed on darwin
-  + lib.optionalString stdenv.isLinux ''
-    patchelf --replace-needed libunbound.so.8 $out/${python.sitePackages}/libunbound.so.8 $out/${python.sitePackages}/_unbound.so
-  '';
-
-  meta = with lib; {
-    description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
-    license = licenses.bsd3;
-    homepage = "https://www.unbound.net";
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cec492852b2a..85ff6f7116b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12754,7 +12754,7 @@ self: super: with self; {
     inherit (pkgs) udev;
   };
 
-  pyunbound = toPythonModule (callPackage ../tools/networking/unbound/python.nix { });
+  pyunbound = callPackage ../development/python-modules/pyunbound { };
 
   pyunifi = callPackage ../development/python-modules/pyunifi { };
 
