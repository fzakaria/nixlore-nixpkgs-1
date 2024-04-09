From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passt: 0.2023_11_10.5ec3634 -> 2024_04_05.954589b
Date: Tue, 09 Apr 2024 00:01:27 +0000
Message-ID: <302697.patch.4d3478f52b90@nixpkgs.nixlore.dev>
In-Reply-To: <302697@nixpkgs.nixlore.dev>
References: <302697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302697/commits/4d3478f52b90b41e1d0266407dc00eadc1e2266e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passt/package.nix | 53 +++++++++++++++++++------------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
index e577b2152503..3ce1715d2a36 100644
--- a/pkgs/by-name/pa/passt/package.nix
+++ b/pkgs/by-name/pa/passt/package.nix
@@ -1,27 +1,37 @@
-{ stdenv, lib, fetchgit }:
+{ lib
+, stdenv
+, fetchurl
+, gitUpdater
+, testers
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "passt";
-  version = "0.2023_11_10.5ec3634";
-  src = fetchgit {
-    url = "git://passt.top/passt";
-    rev = "5ec3634b07215337c2e69d88f9b1d74711897d7d";
-    hash = "sha256-76CD9PYD/NcBkmRYFSZaYl381QJjuWo0VsNdh31d6/M=";
+  version = "2024_04_05.954589b";
+
+  src = fetchurl {
+    url = "https://passt.top/passt/snapshot/passt-${finalAttrs.version}.tar.gz";
+    hash = "sha256-lwiHjr7rv1xBwXktKAsYIjDzNDkHGjZsW/FsQyFbLng=";
+  };
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "VERSION=${finalAttrs.version}"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+
+    updateScript = gitUpdater {
+      url = "https://passt.top/passt";
+    };
   };
-  nativeBuildInputs = [ ];
-  buildInputs = [];
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/share/man/man1
-    cp passt pasta qrap $out/bin/
-    cp passt.1 pasta.1 qrap.1 $out/share/man/man1/
-  '' + (lib.optionalString stdenv.hostPlatform.avx2Support ''
-    cp passt.avx2 pasta.avx2 $out/bin/
-    runHook postInstall
-  '');
+
   meta = with lib; {
     homepage = "https://passt.top/passt/about/";
-    description = "Translation layer between a Layer-2 network interface and native Layer-4 sockets";
+    description = "Plug A Simple Socket Transport";
     longDescription = ''
       passt implements a translation layer between a Layer-2 network interface
       and native Layer-4 sockets (TCP, UDP, ICMP/ICMPv6 echo) on a host.
@@ -34,8 +44,9 @@ stdenv.mkDerivation {
       interfaces on the host, hence not requiring any capabilities or
       privileges.
     '';
-    license = lib.licenses.gpl2Plus;
+    license = [ licenses.bsd3 /* and */ licenses.gpl2Plus ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ _8aed ];
+    mainProgram = "passt";
   };
-}
+})
