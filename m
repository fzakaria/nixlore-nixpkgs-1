From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] voms: move to pkgs/by-name
Date: Sat, 06 Jul 2024 18:50:46 +0000
Message-ID: <325097.patch.e01566ac23ff@nixpkgs.nixlore.dev>
In-Reply-To: <325097@nixpkgs.nixlore.dev>
References: <325097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325097/commits/e01566ac23ff6d3be89b22986b5fd159f5bbb87a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea9855e1756294a65bfc814e9bd5b68510e583a3)
---
 pkgs/by-name/vo/voms/package.nix       | 95 ++++++++++++++++++++++++++
 pkgs/tools/networking/voms/default.nix | 95 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 95 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/vo/voms/package.nix
 delete mode 100644 pkgs/tools/networking/voms/default.nix

diff --git a/pkgs/by-name/vo/voms/package.nix b/pkgs/by-name/vo/voms/package.nix
new file mode 100644
index 000000000000..738ea776b8b0
--- /dev/null
+++ b/pkgs/by-name/vo/voms/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  # Native build inputs
+  autoreconfHook,
+  bison,
+  flex,
+  pkg-config,
+  # Build inputs
+  expat,
+  gsoap,
+  openssl,
+  zlib,
+  # Configuration overridable with .override
+  # If not null, the builder will
+  # create a new output "etc", move "$out/etc" to "$etc/etc"
+  # and symlink "$out/etc" to externalEtc.
+  externalEtc ? "/etc",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "voms";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "italiangrid";
+    repo = "voms";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Xz9+NYaSZsVuoIbyuejVWmwEmsPmMVtBAD94/SXP8ag=";
+  };
+
+  passthru = {
+    inherit externalEtc;
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    pkg-config
+  ];
+
+  buildInputs = [
+    expat
+    gsoap
+    openssl
+    zlib
+  ];
+
+  outputs =
+    [
+      "bin"
+      "out"
+      "dev"
+      "man"
+    ]
+    # `etc` output for default configurations that can optionally be
+    # installed to /etc (system-wide) or profile-path>/etc.
+    ++ lib.optional (externalEtc != null) "etc";
+
+  preAutoreconf = ''
+    mkdir -p aux src/autogen
+  '';
+
+  postAutoreconf = ''
+    # FHS patching
+    substituteInPlace configure \
+      --replace "/usr/bin/soapcpp2" "${gsoap}/bin/soapcpp2"
+
+    # Tell gcc about the location of zlib
+    # See https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=voms
+    export GSOAP_SSL_PP_CFLAGS="$(pkg-config --cflags gsoapssl++ zlib)"
+    export GSOAP_SSL_PP_LIBS="$(pkg-config --libs gsoapssl++ zlib)"
+  '';
+
+  configureFlags = [
+    "--with-gsoap-wsdl2h=${gsoap}/bin/wsdl2h"
+    "--sysconfdir=${placeholder "out"}/etc"
+  ];
+
+  postFixup = lib.optionalString (externalEtc != null) ''
+    moveToOutput etc "$etc"
+    ln -s ${lib.escapeShellArg externalEtc} "$out/etc"
+  '';
+
+  meta = with lib; {
+    description = "The C/C++ VOMS server, client and APIs v2.x";
+    homepage = "https://italiangrid.github.io/voms/";
+    changelog = "https://github.com/italiangrid/voms/blob/master/ChangeLog";
+    license = licenses.asl20;
+    platforms = platforms.linux; # gsoap is currently Linux-only in Nixpkgs
+    maintainers = with maintainers; [ ShamrockLee ];
+  };
+})
diff --git a/pkgs/tools/networking/voms/default.nix b/pkgs/tools/networking/voms/default.nix
deleted file mode 100644
index 738ea776b8b0..000000000000
--- a/pkgs/tools/networking/voms/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  # Native build inputs
-  autoreconfHook,
-  bison,
-  flex,
-  pkg-config,
-  # Build inputs
-  expat,
-  gsoap,
-  openssl,
-  zlib,
-  # Configuration overridable with .override
-  # If not null, the builder will
-  # create a new output "etc", move "$out/etc" to "$etc/etc"
-  # and symlink "$out/etc" to externalEtc.
-  externalEtc ? "/etc",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "voms";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "italiangrid";
-    repo = "voms";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Xz9+NYaSZsVuoIbyuejVWmwEmsPmMVtBAD94/SXP8ag=";
-  };
-
-  passthru = {
-    inherit externalEtc;
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    flex
-    pkg-config
-  ];
-
-  buildInputs = [
-    expat
-    gsoap
-    openssl
-    zlib
-  ];
-
-  outputs =
-    [
-      "bin"
-      "out"
-      "dev"
-      "man"
-    ]
-    # `etc` output for default configurations that can optionally be
-    # installed to /etc (system-wide) or profile-path>/etc.
-    ++ lib.optional (externalEtc != null) "etc";
-
-  preAutoreconf = ''
-    mkdir -p aux src/autogen
-  '';
-
-  postAutoreconf = ''
-    # FHS patching
-    substituteInPlace configure \
-      --replace "/usr/bin/soapcpp2" "${gsoap}/bin/soapcpp2"
-
-    # Tell gcc about the location of zlib
-    # See https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=voms
-    export GSOAP_SSL_PP_CFLAGS="$(pkg-config --cflags gsoapssl++ zlib)"
-    export GSOAP_SSL_PP_LIBS="$(pkg-config --libs gsoapssl++ zlib)"
-  '';
-
-  configureFlags = [
-    "--with-gsoap-wsdl2h=${gsoap}/bin/wsdl2h"
-    "--sysconfdir=${placeholder "out"}/etc"
-  ];
-
-  postFixup = lib.optionalString (externalEtc != null) ''
-    moveToOutput etc "$etc"
-    ln -s ${lib.escapeShellArg externalEtc} "$out/etc"
-  '';
-
-  meta = with lib; {
-    description = "The C/C++ VOMS server, client and APIs v2.x";
-    homepage = "https://italiangrid.github.io/voms/";
-    changelog = "https://github.com/italiangrid/voms/blob/master/ChangeLog";
-    license = licenses.asl20;
-    platforms = platforms.linux; # gsoap is currently Linux-only in Nixpkgs
-    maintainers = with maintainers; [ ShamrockLee ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c96eef29fd9..6ae4003132f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2099,8 +2099,6 @@ with pkgs;
 
   vitess = callPackage ../development/tools/database/vitess { };
 
-  voms = callPackage ../tools/networking/voms { };
-
   vopono = callPackage ../tools/networking/vopono { };
 
   vprof = with python3Packages; toPythonApplication vprof;
