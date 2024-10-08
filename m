From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mdbtools: Allow building with unixODBC and libiodbc
Date: Tue, 08 Oct 2024 20:57:25 +0000
Message-ID: <347347.patch.ca2b92f8a696@nixpkgs.nixlore.dev>
In-Reply-To: <347347@nixpkgs.nixlore.dev>
References: <347347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347347/commits/ca2b92f8a696404349e52f6257d478a18be56e3f
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbtools/package.nix | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
index 02943d4d4091..f2be204dd381 100644
--- a/pkgs/by-name/md/mdbtools/package.nix
+++ b/pkgs/by-name/md/mdbtools/package.nix
@@ -10,6 +10,10 @@
   autoreconfHook,
   txt2man,
   which,
+  withLibiodbc ? false,
+  libiodbc,
+  withUnixODBC ? true,
+  unixODBC,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,18 +27,24 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-XWkFgQZKx9/pjVNEqfp9BwgR7w3fVxQ/bkJEYUvCXPs=";
   };
 
-  configureFlags = [ "--disable-scrollkeeper" ];
+  configureFlags =
+    [ "--disable-scrollkeeper" ]
+    ++ lib.optional withUnixODBC "--with-unixodbc=${unixODBC}"
+    ++ lib.optional withLibiodbc "--with-iodbc=${libiodbc}";
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unused-but-set-variable";
 
-  nativeBuildInputs = [
-    pkg-config
-    bison
-    flex
-    autoreconfHook
-    txt2man
-    which
-  ];
+  nativeBuildInputs =
+    [
+      pkg-config
+      bison
+      flex
+      autoreconfHook
+      txt2man
+      which
+    ]
+    ++ lib.optional withLibiodbc libiodbc
+    ++ lib.optional withUnixODBC unixODBC;
 
   buildInputs = [
     glib
