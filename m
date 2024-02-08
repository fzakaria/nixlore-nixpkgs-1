From: "Kenny Strawn" <Kenny.Strawn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Fix #287288
Date: Thu, 08 Feb 2024 19:17:35 +0000
Message-ID: <287296.patch.3bf12b5d0b58@nixpkgs.nixlore.dev>
In-Reply-To: <287296@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296/commits/3bf12b5d0b587c2987171c70f74fa3c1f44d64eb
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorporate changes to the nmap package that result in zenmap working properly
---
 pkgs/tools/security/nmap/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index 64dcd4f220bd..87e3a8b2f3b9 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
     (if withLua then "--with-liblua=${lua5_4}" else "--without-liblua")
     "--with-liblinear=included"
     "--without-ndiff"
-    "--without-zenmap"
   ];
 
   postInstall = ''
@@ -36,13 +35,27 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}gcc"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ pcre libssh2 libpcap openssl ];
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+    (python3.withPackages(pypkgs: [
+      pypkgs.pygobject3
+    ]))
+    wrapGAppsHook
+  ];
+
+  buildInputs = [ pcre libssh2 libpcap openssl gtk3 ];
 
   enableParallelBuilding = true;
 
   doCheck = false; # fails 3 tests, probably needs the net
 
+  installPhase = ''
+    cd zenmap
+    python setup.py install --prefix=$out
+    sed -i "58a sys.path.append(\"$out/lib/python${python3.sourceVersion.major}.${python3.sourceVersion.minor}/site-packages/\")" $out/bin/zenmap
+  '';
+
   meta = with lib; {
     description = "A free and open source utility for network discovery and security auditing";
     homepage    = "http://www.nmap.org";
