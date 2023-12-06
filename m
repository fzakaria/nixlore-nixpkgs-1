From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yubico-piv-tool: 2.3.1 -> 2.4.1
Date: Wed, 06 Dec 2023 16:46:55 +0000
Message-ID: <272509.patch.9db4b1b7bce7@nixpkgs.nixlore.dev>
In-Reply-To: <272509@nixpkgs.nixlore.dev>
References: <272509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272509/commits/9db4b1b7bce7b5d057bfeec10f5b3c9192d15230
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Yubico/yubico-piv-tool/compare/yubico-piv-tool-2.3.1...yubico-piv-tool-2.4.1
https://developers.yubico.com/yubico-piv-tool/Release_Notes.html
---
 pkgs/tools/misc/yubico-piv-tool/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
index eee35ea8c9d4..825c5fddd1f6 100644
--- a/pkgs/tools/misc/yubico-piv-tool/default.nix
+++ b/pkgs/tools/misc/yubico-piv-tool/default.nix
@@ -8,6 +8,7 @@
 , PCSC
 , gengetopt
 , cmake
+, zlib
 , withApplePCSC ? stdenv.isDarwin
 , gitUpdater
 , testers
@@ -16,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yubico-piv-tool";
-  version = "2.3.1";
+  version = "2.4.1";
 
   src = fetchurl {
     url = "https://developers.yubico.com/yubico-piv-tool/Releases/yubico-piv-tool-${version}.tar.gz";
-    hash = "sha256-2ona/YthhapjU0Z1P53bKa8pvEq9kt2B832dZWC11k4=";
+    hash = "sha256-oaqYtrF06yunfyleCMmAWYupR/aXsbcHygjHbPPdzms=";
   };
 
   postPatch = ''
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ pkg-config cmake gengetopt ];
-  buildInputs = [ openssl check ]
+  buildInputs = [ openssl check zlib.dev ]
     ++ (if withApplePCSC then [ PCSC ] else [ pcsclite ]);
 
   cmakeFlags = [
