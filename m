From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ldmud: fix MacOS iconv link time errors
Date: Fri, 11 Jul 2025 23:17:34 +0000
Message-ID: <424458.patch.468fd1ddba67@nixpkgs.nixlore.dev>
In-Reply-To: <424458@nixpkgs.nixlore.dev>
References: <424458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424458/commits/468fd1ddba67abf549c9ac9cc8d5facb970dd9cb
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LDMud autotools build needs some help finding the right libiconv on
MacOS systems. Without nudging it the right direction with LDFLAGS the
system libiconv is used and produces missing symbol errors at link-time.
---
 pkgs/by-name/ld/ldmud/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
index 90c46c1c35c8..c1ffc7f2f97e 100644
--- a/pkgs/by-name/ld/ldmud/package.nix
+++ b/pkgs/by-name/ld/ldmud/package.nix
@@ -87,10 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature pythonSupport "use-python")
   ];
 
-  preConfigure = lib.optionalString mysqlSupport ''
-    export CPPFLAGS="-I${lib.getDev libmysqlclient}/include/mysql"
-    export LDFLAGS="-L${libmysqlclient}/lib/mysql"
-  '';
+  preConfigure =
+    lib.optionalString mysqlSupport ''
+      export CPPFLAGS="-I${lib.getDev libmysqlclient}/include/mysql"
+      export LDFLAGS="-L${libmysqlclient}/lib/mysql"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export LDFLAGS="$LDFLAGS -L${libiconv}/lib -liconv"
+    '';
 
   installTargets = [
     "install-driver"
