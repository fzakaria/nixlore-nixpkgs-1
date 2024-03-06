From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsync: migrate to by-name
Date: Wed, 06 Mar 2024 00:09:03 +0000
Message-ID: <293617.patch.2f2224456a3d@nixpkgs.nixlore.dev>
In-Reply-To: <293617@nixpkgs.nixlore.dev>
References: <293617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293617/commits/2f2224456a3d498e92d9cb49738ed79b3b182f56
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync/package.nix        | 27 ++++++++++++++++++++++++
 pkgs/tools/compression/zsync/default.nix | 27 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/zs/zsync/package.nix
 delete mode 100644 pkgs/tools/compression/zsync/default.nix

diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
new file mode 100644
index 000000000000..94aa7acce2e0
--- /dev/null
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "zsync";
+  version = "0.6.2";
+
+  src = fetchurl {
+    url = "http://zsync.moria.org.uk/download/${pname}-${version}.tar.bz2";
+    sha256 = "1wjslvfy76szf0mgg2i9y9q30858xyjn6v2acc24zal76d1m778b";
+  };
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # Suppress error "call to undeclared library function 'strcasecmp'" during compilation.
+    # The function is found by the linker correctly, so this doesn't introduce any issues.
+    NIX_CFLAGS_COMPILE = " -Wno-implicit-function-declaration";
+  };
+
+  makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
+
+  meta = with lib; {
+    homepage = "http://zsync.moria.org.uk/";
+    description = "File distribution system using the rsync algorithm";
+    license = licenses.artistic2;
+    maintainers = with maintainers; [ viric ];
+    platforms = with platforms; all;
+  };
+}
diff --git a/pkgs/tools/compression/zsync/default.nix b/pkgs/tools/compression/zsync/default.nix
deleted file mode 100644
index 94aa7acce2e0..000000000000
--- a/pkgs/tools/compression/zsync/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "zsync";
-  version = "0.6.2";
-
-  src = fetchurl {
-    url = "http://zsync.moria.org.uk/download/${pname}-${version}.tar.bz2";
-    sha256 = "1wjslvfy76szf0mgg2i9y9q30858xyjn6v2acc24zal76d1m778b";
-  };
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    # Suppress error "call to undeclared library function 'strcasecmp'" during compilation.
-    # The function is found by the linker correctly, so this doesn't introduce any issues.
-    NIX_CFLAGS_COMPILE = " -Wno-implicit-function-declaration";
-  };
-
-  makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
-
-  meta = with lib; {
-    homepage = "http://zsync.moria.org.uk/";
-    description = "File distribution system using the rsync algorithm";
-    license = licenses.artistic2;
-    maintainers = with maintainers; [ viric ];
-    platforms = with platforms; all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a57d44e72b5..d6703eeba536 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15219,8 +15219,6 @@ with pkgs;
 
   zsv = callPackage ../development/tools/zsv { };
 
-  zsync = callPackage ../tools/compression/zsync { };
-
   zxing = callPackage ../tools/graphics/zxing { };
 
   zkar = callPackage ../tools/security/zkar { };
