From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexio: 1.0-RC1 -> 1.1
Date: Fri, 14 Mar 2025 18:07:26 +0000
Message-ID: <389883.patch.49a729cc22db@nixpkgs.nixlore.dev>
In-Reply-To: <389883@nixpkgs.nixlore.dev>
References: <389883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389883/commits/49a729cc22db7e08944468fa09d34f0d02f82bd5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexio/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/he/hexio/package.nix b/pkgs/by-name/he/hexio/package.nix
index da8bb23251ce..b4bb5997df3a 100644
--- a/pkgs/by-name/he/hexio/package.nix
+++ b/pkgs/by-name/he/hexio/package.nix
@@ -1,35 +1,35 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   pcsclite,
   pth,
-  python2,
+  python3Packages,
 }:
-
 stdenv.mkDerivation rec {
   pname = "hexio";
-  version = "1.0-RC1";
+  version = "1.1";
 
-  src = fetchFromGitHub {
-    sha256 = "08jxkdi0gjsi8s793f9kdlad0a58a0xpsaayrsnpn9bpmm5cgihq";
-    rev = "version-${version}";
+  src = fetchFromGitLab {
     owner = "vanrein";
     repo = "hexio";
+    tag = "v${version}";
+    hash = "sha256-jp7VHT08Rhw5nUtNpqkRHDHT0R51PCBy0cKb1sI6zkg=";
   };
 
   strictDeps = true;
 
+  nativeBuildInputs = [ python3Packages.wrapPython ];
+
   buildInputs = [
     pcsclite
     pth
-    python2
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
-      --replace '-I/usr/local/include/PCSC/' '-I${lib.getDev pcsclite}/include/PCSC/' \
-      --replace '-L/usr/local/lib/pth' '-I${pth}/lib/'
+      --replace-fail '-I/usr/local/include/PCSC/' '-I${lib.getDev pcsclite}/include/PCSC/' \
+      --replace-fail '-L/usr/local/lib/pth' '-I${pth}/lib/'
   '';
 
   installPhase = ''
@@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
     make DESTDIR=$out PREFIX=/ install
   '';
 
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
   meta = with lib; {
     description = "Low-level I/O helpers for hexadecimal, tty/serial devices and so on";
     homepage = "https://github.com/vanrein/hexio";
