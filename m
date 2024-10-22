From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4{,d,v}: upgrade, use GitHub as a mirror
Date: Tue, 22 Oct 2024 22:07:01 +0000
Message-ID: <350557.patch.1f37aa045450@nixpkgs.nixlore.dev>
In-Reply-To: <350557@nixpkgs.nixlore.dev>
References: <350557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350557/commits/1f37aa045450cbfd221618894385effaacd4e6e3
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the Internet Archive's recent struggles, making these packages
reliably available (because they're unfree and don't get cached) has
been more challenging than usual.

This change upgrades them to the latest version from the Perforce FTP
site and uses a GitHub repository as a mirror instead of the Internet
Archive.
---
 .../version-management/p4/default.nix         | 10 ++++----
 .../version-management/p4d/default.nix        | 23 +++++++++++++++----
 .../version-management/p4v/default.nix        | 12 ++++++----
 3 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
index ec01f86a3af0..db06e8943e59 100644
--- a/pkgs/applications/version-management/p4/default.nix
+++ b/pkgs/applications/version-management/p4/default.nix
@@ -33,12 +33,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "p4";
-  version = "2024.1/2596294";
+  version = "2024.1.2655224";
 
   src = fetchurl {
     # Upstream replaces minor versions, so use archived URL.
-    url = "https://web.archive.org/web/20240526153453id_/https://ftp.perforce.com/perforce/r24.1/bin.tools/p4source.tgz";
-    sha256 = "sha256-6+DOJPeVzP4x0UsN9MlZRAyusapBTICX0BuyvVBQBC8=";
+    url = "https://github.com/impl/nix-p4-archive/releases/download/p4-${version}/p4source-${version}.tgz";
+    hash = "sha256-+ftxoN5Ln9uCl8YnqX3tmbyUTZWONsG0iHz7IpIbodQ=";
   };
 
   nativeBuildInputs = [ jam ];
@@ -60,11 +60,13 @@ stdenv.mkDerivation (finalAttrs: rec {
     ++ lib.optionals stdenv.cc.isClang [ "-sOSCOMP=clang" "-sCLANGVER=${stdenv.cc.cc.version}" ]
     ++ lib.optionals stdenv.cc.isGNU [ "-sOSCOMP=gcc" "-sGCCVER=${stdenv.cc.cc.version}" ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ "-sOSVER=26" ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [ "-sOSPLAT=aarch64" ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-sOSVER=1013"
       "-sMACOSX_SDK=${emptyDirectory}"
       "-sLIBC++DIR=${lib.getLib stdenv.cc.libcxx}/lib"
-    ];
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ "-sOSPLAT=arm64" ];
 
   CCFLAGS =
     # The file contrib/optimizations/slide_hash_neon.h is missing from the
diff --git a/pkgs/applications/version-management/p4d/default.nix b/pkgs/applications/version-management/p4d/default.nix
index b441fe846302..bb5a687c5a6f 100644
--- a/pkgs/applications/version-management/p4d/default.nix
+++ b/pkgs/applications/version-management/p4d/default.nix
@@ -5,21 +5,31 @@
 }:
 
 let
+  version = "2024.1.2661979";
+
   # Upstream replaces minor versions, so use cached URLs.
   srcs = {
+    "aarch64-linux" = fetchurl {
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4d-${version}/helix-core-server-${version}-linux26aarch64.tgz";
+      hash = "sha256-LBTUO3hElgNWeDDFX9GF6Me4ZHwoGsjgdrRJMeqPpnw=";
+    };
     "x86_64-linux" = fetchurl {
-      url = "https://web.archive.org/web/20231109221336id_/https://ftp.perforce.com/perforce/r23.1/bin.linux26x86_64/helix-core-server.tgz";
-      sha256 = "b68c4907cf9258ab47102e8f0e489c11d528a8f614bfa45e3a2fa198639e2362";
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4d-${version}/helix-core-server-${version}-linux26x86_64.tgz";
+      hash = "sha256-m8Qsbx5JDsiahKpcbXRzK6BCT+AyGnrf8xeUBMbb6Ic=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4d-${version}/helix-core-server-${version}-macosx12arm64.tgz";
+      hash = "sha256-rZ5Za/Cb/O6no49hWD256G6vTINgNVU0KqcLvujYFAw=";
     };
     "x86_64-darwin" = fetchurl {
-      url = "https://web.archive.org/web/20231109221937id_/https://ftp.perforce.com/perforce/r23.1/bin.macosx1015x86_64/helix-core-server.tgz";
-      sha256 = "fcbf09787ffc29f7237839711447bf19a37ae18a8a7e19b2d30deb3715ae2c11";
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4d-${version}/helix-core-server-${version}-macosx1015x86_64.tgz";
+      hash = "sha256-/BmXiGRVzZBf25ra8rB2DXV/bArrfXOY5BCdHK2DDbE=";
     };
   };
 in
 stdenv.mkDerivation {
   pname = "p4d";
-  version = "2023.1.2513900";
+  inherit version;
 
   src =
     assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system srcs) "p4d is not available for ${stdenv.hostPlatform.system}";
@@ -31,6 +41,9 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
+  # Unnecessary, and seems to segfault on aarch64-darwin.
+  dontStrip = true;
+
   installPhase = ''
     install -D -t $out/bin p4broker p4d p4p
     install -D -t $out/doc/p4d -m 0644 *.txt
diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
index 82aa6b57a8c5..8826f49be1c1 100644
--- a/pkgs/applications/version-management/p4v/default.nix
+++ b/pkgs/applications/version-management/p4v/default.nix
@@ -6,15 +6,17 @@
 }:
 
 let
+  version = "2024.3.2656785";
+
   # Upstream replaces minor versions, so use archived URLs.
   srcs = rec {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20240612193642id_/https://ftp.perforce.com/perforce/r24.2/bin.linux26x86_64/p4v.tgz";
-      sha256 = "sha256-HA99fHcmgli/vVnr0M8ZJEsaZ2ZLzpG3M8S77oDYJyE=";
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4v-${version}/p4v-${version}-linux26x86_64.tgz";
+      hash = "sha256-Jmj14DMP9tyo+QPyyWTNdEjAcYT06mkIvM+FrJgVIz4=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://web.archive.org/web/20240612194532id_/https://ftp.perforce.com/perforce/r24.2/bin.macosx12u/P4V.dmg";
-      sha256 = "sha256-PS7gfDdWspyL//YWLkrsGi5wh6SIeAry2yef1/V0d6o=";
+      url = "https://github.com/impl/nix-p4-archive/releases/download/p4v-${version}/p4v-${version}-macosx12u.dmg";
+      hash = "sha256-bQw6Lu/MQKWkfBwe6ZHu0O+JEbVM+2UjRXLs4njHGe0=";
     };
     # this is universal
     x86_64-darwin = aarch64-darwin;
@@ -25,7 +27,7 @@ let
     else qt6Packages.callPackage ./linux.nix { };
 in mkDerivation {
   pname = "p4v";
-  version = "2024.2/2606884";
+  inherit version;
 
   src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
