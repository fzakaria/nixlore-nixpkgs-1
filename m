From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcc: 2018-04-05 -> 0.0.7-unstable-2025-01-13
Date: Sat, 18 Jan 2025 16:21:18 +0000
Message-ID: <374840.patch.bbfef7c059b6@nixpkgs.nixlore.dev>
In-Reply-To: <374840@nixpkgs.nixlore.dev>
References: <374840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374840/commits/bbfef7c059b64cf515ac49f3b9d3611b650da6d9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/endrazine/wcc/compare/f141963ff193d7e1931d41acde36d20d7221e74f...503f6dfed71e5907e875e62bdf87905c6bce50b5

<!-- ps-id: 6096655f-e1c9-4b72-a7ab-b65fa9e152e6 -->
---
 pkgs/by-name/wc/wcc/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 3754246df189..72c61d940942 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "wcc-unstable";
-  version = "2018-04-05";
+  version = "0.0.7-unstable-2025-01-13";
 
   src = fetchFromGitHub {
     owner = "endrazine";
     repo = "wcc";
-    rev = "f141963ff193d7e1931d41acde36d20d7221e74f";
-    sha256 = "1f0w869x0176n5nsq7m70r344gv5qvfmk7b58syc0jls8ghmjvb4";
+    rev = "fe1f71d7f6c756e196b82a884dc38bb8f8aef4d3";
+    sha256 = "sha256-Kb9QIL+W0JFdfweqZL05OajXGGqXn6e6Jv3IVCr3BwQ=";
     fetchSubmodules = true;
   };
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   installFlags = [ "DESTDIR=$(out)" ];
 
   preInstall = ''
-    mkdir -p $out/usr/bin
+    mkdir -p $out/usr/bin $out/lib/x86_64-linux-gnu
   '';
 
   postInstall = ''
@@ -49,9 +49,9 @@ stdenv.mkDerivation {
     cp doc/manpages/*.1 $out/share/man/man1/
   '';
 
-  preFixup = ''
-    # Let patchShebangs rewrite shebangs with wsh.
-    PATH+=:$out/bin
+  postFixup = ''
+    # not detected by patchShebangs
+    substituteInPlace $out/bin/wcch --replace-fail '#!/usr/bin/wsh' "#!$out/bin/wsh"
   '';
 
   enableParallelBuilding = true;
