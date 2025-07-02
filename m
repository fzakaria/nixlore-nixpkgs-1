From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magic-vlsi: 8.3.529 -> 8.3.530, fix technology missing
Date: Wed, 02 Jul 2025 15:35:54 +0000
Message-ID: <421821.patch.678ffaca3c41@nixpkgs.nixlore.dev>
In-Reply-To: <421821@nixpkgs.nixlore.dev>
References: <421821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421821/commits/678ffaca3c410cb5d754e7744b81aa88b7470282
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/ma/magic-vlsi/package.nix | 39 ++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index fd1d5a6909c0..14a63b1c83f2 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  git,
   python3,
   m4,
   cairo,
@@ -15,14 +16,21 @@
 
 stdenv.mkDerivation rec {
   pname = "magic-vlsi";
-  version = "8.3.529";
+  version = "8.3.530";
 
-  src = fetchurl {
-    url = "http://opencircuitdesign.com/magic/archive/magic-${version}.tgz";
-    sha256 = "sha256-O5NauR2TYRS2bzEVQlhCqkshlojIGqM1Y3KLN00YP40=";
+  src = fetchFromGitHub {
+    owner = "RTimothyEdwards";
+    repo = "magic";
+    tag = "${version}";
+    sha256 = "sha256-OQPOEDcU0BuGdI7+saOTntosa8+mQcGbZuwzIlvRBSk=";
+    leaveDotGit = true;
   };
 
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [
+    python3
+    git
+  ];
+
   buildInputs = [
     cairo
     libX11
@@ -46,6 +54,25 @@ stdenv.mkDerivation rec {
     patchShebangs scripts/*
   '';
 
+  postInstall = ''
+    # Fix necessary files missing in sys directory
+    mkdir -p $out/lib/magic/sys
+
+    shopt -s nullglob
+
+    for techfile in scmos/*.tech; do
+      install -Dm644 "$techfile" $out/lib/magic/sys/$(basename "$techfile")
+    done
+
+    for dstylefile in scmos/*.dstyle; do
+      install -Dm644 "$dstylefile" $out/lib/magic/sys/$(basename "$dstylefile")
+    done
+
+    for cmapfile in scmos/*.cmap; do
+      install -Dm644 "$cmapfile" $out/lib/magic/sys/$(basename "$cmapfile")
+    done
+  '';
+
   env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
 
   meta = with lib; {
