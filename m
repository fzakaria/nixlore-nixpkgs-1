From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] darwin.libresolv: convert to Meson and use mkAppleDerivation
Date: Thu, 10 Oct 2024 22:38:23 +0000
Message-ID: <347814.patch.375057b9f515@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/375057b9f51530b0be3c17b17bfd54fc9e5b0999
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/default.nix  |  4 +-
 .../libresolv/default.nix                     | 52 -----------------
 .../libresolv/meson.build.in                  | 57 +++++++++++++++++++
 .../libresolv/package.nix                     | 49 ++++++++++++++++
 .../apple-source-releases/versions.json       |  4 ++
 5 files changed, 112 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4d5978abdfde..d51ed593173d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -294,7 +294,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
       applePackage "libplatform"       "osx-10.12.6"     "sha256-6McMTjw55xtnCsFI3AB1osRagnuB5pSTqeMKD3gpGtM=" {}
     else macosPackages_11_0_1.libplatform;
     libpthread      = applePackage "libpthread"        "osx-10.12.6"     "sha256-QvJ9PERmrCWBiDmOWrLvQUKZ4JxHuh8gS5nlZKDLqE8=" {};
-    libresolv       = applePackage "libresolv"         "osx-10.12.6"     "sha256-FtvwjJKSFX6j9APYPC8WLXVOjbHLZa1Gcoc8yxLy8qE=" {};
+    libresolv       = callPackage ./libresolv/package.nix { };
     Libsystem       = applePackage "Libsystem"         "osx-10.12.6"     "sha256-zvRdCP//TjKCGAqm/5nJXPppshU1cv2fg/L/yK/olGQ=" { inherit (pkgs.darwin.apple_sdk) sdkRoot; };
     libutil         = applePackage "libutil"           "osx-10.12.6"     "sha256-4PFuk+CTLwvd/Ll9GLBkiIM0Sh/CVaiKwh5m1noheRs=" {};
     libunwind       = applePackage "libunwind"         "osx-10.12.6"     "sha256-CC0sndP/mKYe3dZu3v7fjuDASV4V4w7dAcnWMvpoquE=" {};
@@ -330,7 +330,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     };
     libutilHeaders  = pkgs.darwin.libutil.override { headersOnly = true; };
     hfsHeaders      = pkgs.darwin.hfs.override { headersOnly = true; };
-    libresolvHeaders= pkgs.darwin.libresolv.override { headersOnly = true; };
+    libresolvHeaders= lib.getDev self.libresolv;
 
     # TODO(matthewbauer):
     # To be removed, once I figure out how to build a newer Security version.
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix
deleted file mode 100644
index 2a8a609472a2..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, appleDerivation', stdenv, stdenvNoCC, Libinfo, configdHeaders, mDNSResponder
-, headersOnly ? false
-}:
-
-appleDerivation' (if headersOnly then stdenvNoCC else stdenv) {
-  buildInputs = lib.optionals (!headersOnly) [ Libinfo configdHeaders mDNSResponder ];
-
-  buildPhase = lib.optionalString (!headersOnly) ''
-    $CC -I. -c dns_util.c
-    $CC -I. -c dns.c
-    $CC -I. -c dns_async.c
-    $CC -I. -c base64.c
-    $CC -I. -c dst_api.c
-    $CC -I. -c dst_hmac_link.c
-    $CC -I. -c dst_support.c
-    $CC -I. -c ns_date.c
-    $CC -I. -c ns_name.c
-    $CC -I. -c ns_netint.c
-    $CC -I. -c ns_parse.c
-    $CC -I. -c ns_print.c
-    $CC -I. -c ns_samedomain.c
-    $CC -I. -c ns_sign.c
-    $CC -I. -c ns_ttl.c
-    $CC -I. -c ns_verify.c
-    $CC -I. -c res_comp.c
-    $CC -I. -c res_data.c
-    $CC -I. -c res_debug.c
-    $CC -I. -c res_findzonecut.c
-    $CC -I. -c res_init.c
-    $CC -I. -c res_mkquery.c
-    $CC -I. -c res_mkupdate.c
-    $CC -I. -c res_query.c
-    $CC -I. -c res_send.c
-    $CC -I. -c res_sendsigned.c
-    $CC -I. -c res_update.c
-    $CC -dynamiclib -install_name $out/lib/libresolv.9.dylib -current_version 1.0.0 -compatibility_version 1.0.0 -o libresolv.9.dylib *.o
-  '';
-
-  installPhase = ''
-    mkdir -p $out/include $out/include/arpa $out/lib
-
-    cp dns.h           $out/include/
-    cp dns_util.h      $out/include
-    cp nameser.h       $out/include
-    ln -s ../nameser.h $out/include/arpa
-    cp resolv.h        $out/include
-  '' + lib.optionalString (!headersOnly) ''
-
-    cp libresolv.9.dylib $out/lib
-    ln -s libresolv.9.dylib $out/lib/libresolv.dylib
-  '';
-}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in
new file mode 100644
index 000000000000..6a7c523a164c
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in
@@ -0,0 +1,57 @@
+# Build settings based on the upstream Xcode project.
+# See: https://github.com/apple-oss-distributions/libresolv/blob/main/libresolv.xcodeproj/project.pbxproj
+
+# Project settings
+project('libresolv', 'c', version : '@version@')
+
+
+# Dependencies
+cc = meson.get_compiler('c')
+
+
+# Libraries
+libresolv = library(
+    'resolv',
+    darwin_versions : '1',
+    install : true,
+    sources : [
+        'base64.c',
+        'dns.c',
+        'dns_async.c',
+        'dns_util.c',
+        'dst_api.c',
+        'dst_hmac_link.c',
+        'dst_support.c',
+        'ns_date.c',
+        'ns_name.c',
+        'ns_netint.c',
+        'ns_parse.c',
+        'ns_print.c',
+        'ns_samedomain.c',
+        'ns_sign.c',
+        'ns_ttl.c',
+        'ns_verify.c',
+        'res_comp.c',
+        'res_data.c',
+        'res_debug.c',
+        'res_findzonecut.c',
+        'res_init.c',
+        'res_mkquery.c',
+        'res_mkupdate.c',
+        'res_query.c',
+        'res_send.c',
+        'res_sendsigned.c',
+        'res_update.c',
+    ],
+    soversion : '9'
+)
+install_headers(
+    'dns.h',
+    'dns_util.h',
+    'nameser.h',
+    'resolv.h',
+)
+install_man(
+    'resolver.3',
+    'resolver.5',
+)
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix
new file mode 100644
index 000000000000..16772607ea1a
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  apple-sdk_11,
+  mkAppleDerivation,
+}:
+
+let
+  configd = apple-sdk_11.sourceRelease "configd";
+  Libinfo = apple-sdk_11.sourceRelease "Libinfo";
+
+  # `arpa/nameser_compat.h` is included in the Libc source release instead of libresolv.
+  Libc = apple-sdk_11.sourceRelease "Libc";
+in
+mkAppleDerivation {
+  releaseName = "libresolv";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  xcodeHash = "sha256-YcqscjaTBvqXePItsGLImij7sFQ6u0AP/MlfkKsGND8=";
+
+  postUnpack = ''
+    mkdir -p "$sourceRoot/arpa"
+    ln -s "$NIX_BUILD_TOP/$sourceRoot/nameser.h" "$sourceRoot/arpa/nameser.h"
+  '';
+
+  # Remove unsupported availability annotations to support SDK without updated availability headers.
+  postPatch = ''
+    substituteInPlace dns_util.h \
+      --replace-fail 'API_DEPRECATED_BEGIN("dns_util is deprecated.", macos(10.0, 13.0), ios(1.0, 16.0), watchos(1.0, 9.0), tvos(1.0, 16.0))' "" \
+      --replace-fail API_DEPRECATED_END ""
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-I${configd}/dnsinfo -I${Libinfo}/lookup.subproj";
+
+  postInstall = ''
+    mkdir -p "$out/include/arpa"
+    ln -s ../nameser.h "$out/include/arpa"
+    cp ${Libc}/include/arpa/nameser_compat.h "$out/include/arpa"
+  '';
+
+  meta = {
+    description = "libresolv implementation for Darwin";
+    license = lib.licenses.apple-psl10;
+  };
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 2e8d6d49694d..05a0469e5049 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -42,5 +42,9 @@
   "libiconv": {
     "hash": "sha256-TGt6rsU52ztfW2rCqwnhMAExLbexI/59IoDOGY+XGu0=",
     "version": "99"
+  },
+  "libresolv": {
+    "hash": "sha256-FtvwjJKSFX6j9APYPC8WLXVOjbHLZa1Gcoc8yxLy8qE=",
+    "version": "64"
   }
 }
