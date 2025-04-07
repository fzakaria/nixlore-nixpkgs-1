From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libsemanage: move to by-name
Date: Mon, 07 Apr 2025 04:39:41 +0000
Message-ID: <396725.patch.fed5b5755b6c@nixpkgs.nixlore.dev>
In-Reply-To: <396725@nixpkgs.nixlore.dev>
References: <396725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396725/commits/fed5b5755b6cff7290f18337c7df0772f8686424
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsemanage/package.nix       | 82 +++++++++++++++++++
 .../os-specific/linux/libsemanage/default.nix | 82 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 82 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/li/libsemanage/package.nix
 delete mode 100644 pkgs/os-specific/linux/libsemanage/default.nix

diff --git a/pkgs/by-name/li/libsemanage/package.nix b/pkgs/by-name/li/libsemanage/package.nix
new file mode 100644
index 000000000000..277d7d5238b3
--- /dev/null
+++ b/pkgs/by-name/li/libsemanage/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  bison,
+  flex,
+  libsepol,
+  libselinux,
+  bzip2,
+  audit,
+  enablePython ? true,
+  swig ? null,
+  python3 ? null,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsemanage";
+  version = "3.8.1";
+  inherit (libsepol) se_url;
+
+  src = fetchurl {
+    url = "${se_url}/${version}/libsemanage-${version}.tar.gz";
+    sha256 = "sha256-ezkSeyGcxwv9k1pK9rDyuoPUs1yRbyU8fpQsI6tJDwc=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ] ++ lib.optional enablePython "py";
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      bison
+      flex
+      pkg-config
+    ]
+    ++ lib.optionals enablePython [
+      python3
+      swig
+    ];
+
+  buildInputs = [
+    libsepol
+    libselinux
+    bzip2
+    audit
+  ] ++ lib.optional enablePython python3;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "INCLUDEDIR=$(dev)/include"
+    "MAN3DIR=$(man)/share/man/man3"
+    "MAN5DIR=$(man)/share/man/man5"
+    "PYTHON=python"
+    "PYPREFIX=python"
+    "PYTHONLIBDIR=$(py)/${python3.sitePackages}"
+    "DEFAULT_SEMANAGE_CONF_LOCATION=$(out)/etc/selinux/semanage.conf"
+  ];
+
+  # The following turns the 'clobbered' error into a warning
+  # which should fix the following error:
+  #
+  # semanage_store.c: In function 'semanage_exec_prog':
+  # semanage_store.c:1278:6: error: variable 'i' might be clobbered by 'longjmp' or 'vfork' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wclobbered-Werror=clobbered8;;]
+  #  1278 |  int i;
+  #       |      ^
+  # cc1: all warnings being treated as errors
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=clobbered" ];
+
+  installTargets = [ "install" ] ++ lib.optionals enablePython [ "install-pywrap" ];
+
+  enableParallelBuilding = true;
+
+  meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
+    description = "Policy management tools for SELinux";
+    license = lib.licenses.lgpl21;
+  };
+}
diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
deleted file mode 100644
index 465d06aa1033..000000000000
--- a/pkgs/os-specific/linux/libsemanage/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  bison,
-  flex,
-  libsepol,
-  libselinux,
-  bzip2,
-  audit,
-  enablePython ? true,
-  swig ? null,
-  python ? null,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsemanage";
-  version = "3.8.1";
-  inherit (libsepol) se_url;
-
-  src = fetchurl {
-    url = "${se_url}/${version}/libsemanage-${version}.tar.gz";
-    sha256 = "sha256-ezkSeyGcxwv9k1pK9rDyuoPUs1yRbyU8fpQsI6tJDwc=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ] ++ lib.optional enablePython "py";
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      bison
-      flex
-      pkg-config
-    ]
-    ++ lib.optionals enablePython [
-      python
-      swig
-    ];
-
-  buildInputs = [
-    libsepol
-    libselinux
-    bzip2
-    audit
-  ] ++ lib.optional enablePython python;
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "INCLUDEDIR=$(dev)/include"
-    "MAN3DIR=$(man)/share/man/man3"
-    "MAN5DIR=$(man)/share/man/man5"
-    "PYTHON=python"
-    "PYPREFIX=python"
-    "PYTHONLIBDIR=$(py)/${python.sitePackages}"
-    "DEFAULT_SEMANAGE_CONF_LOCATION=$(out)/etc/selinux/semanage.conf"
-  ];
-
-  # The following turns the 'clobbered' error into a warning
-  # which should fix the following error:
-  #
-  # semanage_store.c: In function 'semanage_exec_prog':
-  # semanage_store.c:1278:6: error: variable 'i' might be clobbered by 'longjmp' or 'vfork' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wclobbered-Werror=clobbered8;;]
-  #  1278 |  int i;
-  #       |      ^
-  # cc1: all warnings being treated as errors
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=clobbered" ];
-
-  installTargets = [ "install" ] ++ lib.optionals enablePython [ "install-pywrap" ];
-
-  enableParallelBuilding = true;
-
-  meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
-    description = "Policy management tools for SELinux";
-    license = lib.licenses.lgpl21;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e1655d4fde1..571e8da9aec2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13040,10 +13040,6 @@ with pkgs;
 
   cryptodev = linuxPackages.cryptodev;
 
-  libsemanage = callPackage ../os-specific/linux/libsemanage {
-    python = python3;
-  };
-
   librasterlite2 = callPackage ../development/libraries/librasterlite2 {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
