From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] tulip: fix compilation by adding the `-fpermissive` flag A typecast from unsigned char* to char* in the source broke the build
Date: Thu, 03 Oct 2024 01:21:25 +0000
Message-ID: <346040.patch.3bbaf9e036c6@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/3bbaf9e036c6fe873b0d05fed0625c591fc6c313
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/tulip/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/misc/tulip/default.nix b/pkgs/applications/science/misc/tulip/default.nix
index 471431aefb49..747231e738bc 100644
--- a/pkgs/applications/science/misc/tulip/default.nix
+++ b/pkgs/applications/science/misc/tulip/default.nix
@@ -47,12 +47,15 @@ stdenv.mkDerivation rec {
 
   qtWrapperArgs = [ ''--prefix PATH : ${lib.makeBinPath [ python3 ]}'' ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-    # fatal error: 'Python.h' file not found
-    "-I${python3}/include/${python3.libPrefix}"
-    # error: format string is not a string literal (potentially insecure)
-    "-Wno-format-security"
-  ]);
+  env.NIX_CFLAGS_COMPILE =
+    # error: invalid conversion from 'unsigned char*' to 'char*'
+    "-fpermissive "
+    + (lib.optionalString stdenv.hostPlatform.isDarwin (toString [
+      # fatal error: 'Python.h' file not found
+      "-I${python3}/include/${python3.libPrefix}"
+      # error: format string is not a string literal (potentially insecure)
+      "-Wno-format-security"
+    ]));
 
   # FIXME: "make check" needs Docbook's DTD 4.4, among other things.
   doCheck = false;
