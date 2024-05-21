From: "alina sireneva" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulk_extractor: 2.0.6 -> 2.1.1, fixed darwin build
Date: Tue, 21 May 2024 09:43:00 +0000
Message-ID: <313351.patch.c9b8942ef57a@nixpkgs.nixlore.dev>
In-Reply-To: <313351@nixpkgs.nixlore.dev>
References: <313351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313351/commits/c9b8942ef57a9b4928a0e0a4ab855f69b75585b7
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk_extractor/package.nix | 26 +++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
index d15f4eaeedb1..563b908400c9 100644
--- a/pkgs/by-name/bu/bulk_extractor/package.nix
+++ b/pkgs/by-name/bu/bulk_extractor/package.nix
@@ -7,34 +7,50 @@
 , libewf
 , libxml2
 , openssl
-, tre
 , zlib
+, pkg-config
+, python310
+, re2
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bulk_extractor";
-  version = "2.0.6";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "simsong";
     repo = "bulk_extractor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LNdRN4pEA0rVEyKiBKGJgTKA4veVvsuP3ufiolHTk/s=";
+    hash = "sha256-Jj/amXESFBu/ZaiIRlDKmtWTBVQ2TEvOM2jBYP3y1L8=";
     fetchSubmodules = true;
   };
 
   enableParallelBuilding = true;
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    pkg-config
+    python310
+    autoreconfHook
+  ];
   buildInputs = [
     exiv2
     flex
     libewf
     libxml2
     openssl
-    tre
     zlib
+    re2
   ];
 
+  preAutoreconf = ''
+    python3 etc/makefile_builder.py
+    autoheader -f
+    aclocal -I m4
+  '';
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace src/be20_api/feature_recorder_set.cpp --replace-fail '#warn ' '#warning '
+  '';
+
   meta = with lib; {
     description = "A digital forensics tool for extracting information from file systems";
     longDescription = ''
