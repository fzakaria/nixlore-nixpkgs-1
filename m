From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] collabora-online: fix build against poco-1.14
Date: Sat, 01 Feb 2025 08:22:06 +0000
Message-ID: <378470.patch.9bee5dacef8c@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/9bee5dacef8c7b6ccbabe214bf1ce42bc1d4cc5f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some missing includes for collabora online to actually use
the poco-json library.

Upstream pull request at
https://github.com/CollaboraOnline/online/issues/11175
---
 pkgs/by-name/co/collabora-online/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
index 62c33c455c32..23968d6bae2c 100644
--- a/pkgs/by-name/co/collabora-online/package.nix
+++ b/pkgs/by-name/co/collabora-online/package.nix
@@ -3,6 +3,7 @@
   cairo,
   cppunit,
   fetchFromGitHub,
+  fetchpatch,
   fetchNpmDeps,
   lib,
   libcap,
@@ -63,7 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-lokit-path=${libreoffice-collabora.src}/include"
   ];
 
-  patches = [ ./fix-file-server-regex.patch ];
+  patches = [
+    ./fix-file-server-regex.patch
+    # Remove after next release
+    (fetchpatch {
+      name = "add-missing-includes-for-poco-1.14.1";
+      url = "https://patch-diff.githubusercontent.com/raw/CollaboraOnline/online/pull/11196.patch";
+      hash = "sha256-ke4dOxITFHK3xMXIdp+zzUEGYMyDxMJrbbXTN+LaoVU=";
+    })
+  ];
 
   postPatch = ''
     cp ${./package-lock.json} ${finalAttrs.npmRoot}/package-lock.json
