From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unbound: fix formatting
Date: Sun, 05 Jan 2025 04:13:17 +0000
Message-ID: <371057.patch.52b0186d7b7e@nixpkgs.nixlore.dev>
In-Reply-To: <371057@nixpkgs.nixlore.dev>
References: <371057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371057/commits/52b0186d7b7edd3925bd23c560d3f3077c9b8d29
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbound/package.nix | 265 ++++++++++++++++------------
 1 file changed, 154 insertions(+), 111 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 3caf97ff8c22..3bd531a3ef37 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -1,23 +1,24 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, openssl
-, nettle
-, expat
-, flex
-, libevent
-, libsodium
-, protobufc
-, hiredis
-, python ? null
-, swig
-, dns-root-data
-, pkg-config
-, makeWrapper
-, symlinkJoin
-, bison
-, nixosTests
-, buildPackages
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  openssl,
+  nettle,
+  expat,
+  flex,
+  libevent,
+  libsodium,
+  protobufc,
+  hiredis,
+  python ? null,
+  swig,
+  dns-root-data,
+  pkg-config,
+  makeWrapper,
+  symlinkJoin,
+  bison,
+  nixosTests,
+  buildPackages,
   #
   # By default unbound will not be built with systemd support. Unbound is a very
   # common dependency. The transitive dependency closure of systemd also
@@ -27,29 +28,29 @@
   # systemd integration.
   # For the daemon use-case, that needs to notify systemd, use `unbound-with-systemd`.
   #
-, withSystemd ? false
-, systemd ? null
+  withSystemd ? false,
+  systemd ? null,
   # optionally support DNS-over-HTTPS as a server
-, withDoH ? false
-, withECS ? false
-, withDNSCrypt ? false
-, withDNSTAP ? false
-, withTFO ? false
-, withRedis ? false
-# Avoid .lib depending on lib.getLib openssl
-# The build gets a little hacky, so in some cases we disable this approach.
-, withSlimLib ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl && !withDNSTAP
-# enable support for python plugins in unbound: note this is distinct from pyunbound
-# see https://unbound.docs.nlnetlabs.nl/en/latest/developer/python-modules.html
-, withPythonModule ? false
-# enable support for .so plugins
-, withDynlibModule ? false
-, withLto ? !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW
-, withMakeWrapper ? !stdenv.hostPlatform.isMinGW
-, libnghttp2
-
-# for passthru.tests
-, gnutls
+  withDoH ? false,
+  withECS ? false,
+  withDNSCrypt ? false,
+  withDNSTAP ? false,
+  withTFO ? false,
+  withRedis ? false,
+  # Avoid .lib depending on lib.getLib openssl
+  # The build gets a little hacky, so in some cases we disable this approach.
+  withSlimLib ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl && !withDNSTAP,
+  # enable support for python plugins in unbound: note this is distinct from pyunbound
+  # see https://unbound.docs.nlnetlabs.nl/en/latest/developer/python-modules.html
+  withPythonModule ? false,
+  # enable support for .so plugins
+  withDynlibModule ? false,
+  withLto ? !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW,
+  withMakeWrapper ? !stdenv.hostPlatform.isMinGW,
+  libnghttp2,
+
+  # for passthru.tests
+  gnutls,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -63,15 +64,29 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CFsd8tdFL+JbxmDZoWdStvWcs9azSaLtMG8Ih5oXE/A=";
   };
 
-  outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
+  outputs = [
+    "out"
+    "lib"
+    "man"
+  ]; # "dev" would only split ~20 kB
 
   nativeBuildInputs =
     lib.optionals withMakeWrapper [ makeWrapper ]
     ++ lib.optionals withDNSTAP [ protobufc ]
-    ++ [ pkg-config flex bison ]
+    ++ [
+      pkg-config
+      flex
+      bison
+    ]
     ++ lib.optionals withPythonModule [ swig ];
 
-  buildInputs = [ openssl nettle expat libevent ]
+  buildInputs =
+    [
+      openssl
+      nettle
+      expat
+      libevent
+    ]
     ++ lib.optionals withSystemd [ systemd ]
     ++ lib.optionals withDoH [ libnghttp2 ]
     ++ lib.optionals withPythonModule [ python ];
@@ -82,49 +97,70 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  configureFlags = [
-    "--with-ssl=${openssl.dev}"
-    "--with-libexpat=${expat.dev}"
-    "--with-libevent=${libevent.dev}"
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--sbindir=\${out}/bin"
-    "--with-rootkey-file=${dns-root-data}/root.key"
-    "--enable-pie"
-    "--enable-relro-now"
-  ] ++ lib.optionals (!withLto) [
-    "--disable-flto"
-  ] ++ lib.optionals withSystemd [
-    "--enable-systemd"
-  ] ++ lib.optionals withPythonModule [
-    "--with-pythonmodule"
-  ] ++ lib.optionals withDynlibModule [
-    "--with-dynlibmodule"
-  ] ++ lib.optionals withDoH [
-    "--with-libnghttp2=${libnghttp2.dev}"
-  ] ++ lib.optionals withECS [
-    "--enable-subnet"
-  ] ++ lib.optionals withDNSCrypt [
-    "--enable-dnscrypt"
-    "--with-libsodium=${symlinkJoin { name = "libsodium-full"; paths = [ libsodium.dev libsodium.out ]; }}"
-  ] ++ lib.optionals withDNSTAP [
-    "--enable-dnstap"
-  ] ++ lib.optionals withTFO [
-    "--enable-tfo-client"
-    "--enable-tfo-server"
-  ] ++ lib.optionals withRedis [
-    "--enable-cachedb"
-    "--with-libhiredis=${hiredis}"
-  ];
+  configureFlags =
+    [
+      "--with-ssl=${openssl.dev}"
+      "--with-libexpat=${expat.dev}"
+      "--with-libevent=${libevent.dev}"
+      "--localstatedir=/var"
+      "--sysconfdir=/etc"
+      "--sbindir=\${out}/bin"
+      "--with-rootkey-file=${dns-root-data}/root.key"
+      "--enable-pie"
+      "--enable-relro-now"
+    ]
+    ++ lib.optionals (!withLto) [
+      "--disable-flto"
+    ]
+    ++ lib.optionals withSystemd [
+      "--enable-systemd"
+    ]
+    ++ lib.optionals withPythonModule [
+      "--with-pythonmodule"
+    ]
+    ++ lib.optionals withDynlibModule [
+      "--with-dynlibmodule"
+    ]
+    ++ lib.optionals withDoH [
+      "--with-libnghttp2=${libnghttp2.dev}"
+    ]
+    ++ lib.optionals withECS [
+      "--enable-subnet"
+    ]
+    ++ lib.optionals withDNSCrypt [
+      "--enable-dnscrypt"
+      "--with-libsodium=${
+        symlinkJoin {
+          name = "libsodium-full";
+          paths = [
+            libsodium.dev
+            libsodium.out
+          ];
+        }
+      }"
+    ]
+    ++ lib.optionals withDNSTAP [
+      "--enable-dnstap"
+    ]
+    ++ lib.optionals withTFO [
+      "--enable-tfo-client"
+      "--enable-tfo-server"
+    ]
+    ++ lib.optionals withRedis [
+      "--enable-cachedb"
+      "--with-libhiredis=${hiredis}"
+    ];
 
   PROTOC_C = lib.optionalString withDNSTAP "${protobufc}/bin/protoc-c";
 
   # Remove references to compile-time dependencies that are included in the configure flags
-  postConfigure = let
-    inherit (builtins) storeDir;
-  in ''
-    sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
-  '';
+  postConfigure =
+    let
+      inherit (builtins) storeDir;
+    in
+    ''
+      sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
+    '';
 
   doCheck = true;
 
@@ -135,35 +171,42 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "configfile=\${out}/etc/unbound/unbound.conf" ];
 
-  postInstall = ''
-    make unbound-event-install
-  '' + lib.optionalString withMakeWrapper ''
-    wrapProgram $out/bin/unbound-control-setup \
-      --prefix PATH : ${lib.makeBinPath [ openssl ]}
-  '' + lib.optionalString (withMakeWrapper && withPythonModule) ''
-    wrapProgram $out/bin/unbound \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-      --argv0 $out/bin/unbound
-  '';
-
-  preFixup = lib.optionalString withSlimLib
-    # Build libunbound again, but only against nettle instead of openssl.
-    # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
+  postInstall =
+    ''
+      make unbound-event-install
     ''
-      appendToVar configureFlags "--with-nettle=${nettle.dev}"
-      appendToVar configureFlags "--with-libunbound-only"
-      configurePhase
-      buildPhase
-      if [ -n "$doCheck" ]; then
-          checkPhase
-      fi
-      installPhase
+    + lib.optionalString withMakeWrapper ''
+      wrapProgram $out/bin/unbound-control-setup \
+        --prefix PATH : ${lib.makeBinPath [ openssl ]}
     ''
-  # get rid of runtime dependencies on $dev outputs
-  + ''substituteInPlace "$lib/lib/libunbound.la" ''
-  + lib.concatMapStrings
-    (pkg: lib.optionalString (pkg ? dev) " --replace '-L${pkg.dev}/lib' '-L${pkg.out}/lib' --replace '-R${pkg.dev}/lib' '-R${pkg.out}/lib'")
-    (builtins.filter (p: p != null) finalAttrs.buildInputs);
+    + lib.optionalString (withMakeWrapper && withPythonModule) ''
+      wrapProgram $out/bin/unbound \
+        --prefix PYTHONPATH : "$out/${python.sitePackages}" \
+        --argv0 $out/bin/unbound
+    '';
+
+  preFixup =
+    lib.optionalString withSlimLib
+      # Build libunbound again, but only against nettle instead of openssl.
+      # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
+      ''
+        appendToVar configureFlags "--with-nettle=${nettle.dev}"
+        appendToVar configureFlags "--with-libunbound-only"
+        configurePhase
+        buildPhase
+        if [ -n "$doCheck" ]; then
+            checkPhase
+        fi
+        installPhase
+      ''
+    # get rid of runtime dependencies on $dev outputs
+    + ''substituteInPlace "$lib/lib/libunbound.la" ''
+    + lib.concatMapStrings (
+      pkg:
+      lib.optionalString (
+        pkg ? dev
+      ) " --replace '-L${pkg.dev}/lib' '-L${pkg.out}/lib' --replace '-R${pkg.dev}/lib' '-R${pkg.out}/lib'"
+    ) (builtins.filter (p: p != null) finalAttrs.buildInputs);
 
   passthru.tests = {
     inherit gnutls;
