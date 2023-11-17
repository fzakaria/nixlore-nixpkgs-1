From: "Marco Burro" <marcoburro98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpExtensions.php-spx: rename extension and folder
Date: Fri, 17 Nov 2023 11:53:34 +0000
Message-ID: <268098.patch.f9a2a9f18aaa@nixpkgs.nixlore.dev>
In-Reply-To: <268098@nixpkgs.nixlore.dev>
References: <268098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268098/commits/f9a2a9f18aaa3441681a3888cf8b127308eb3682
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure allowAliases for old extension name
---
 .../php-packages/php-spx/default.nix          | 32 -------------------
 pkgs/development/php-packages/spx/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  6 ++--
 3 files changed, 36 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/php-packages/php-spx/default.nix
 create mode 100644 pkgs/development/php-packages/spx/default.nix

diff --git a/pkgs/development/php-packages/php-spx/default.nix b/pkgs/development/php-packages/php-spx/default.nix
deleted file mode 100644
index 020927ccf491..000000000000
--- a/pkgs/development/php-packages/php-spx/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ buildPecl, lib, fetchFromGitHub, zlib }:
-
-let
-  version = "0.4.14";
-in buildPecl {
-  inherit version;
-  pname = "spx";
-
-  src = fetchFromGitHub {
-    owner = "NoiseByNorthwest";
-    repo = "php-spx";
-    rev = "v${version}";
-    hash = "sha256-LdR3ilknSUuNTAb9wfIpNGdaR3uwd4C47nZYRzfTfx8=";
-  };
-
-  configureFlags = [
-    "--with-zlib-dir=${zlib.dev}"
-  ];
-
-  preConfigure = ''
-    substituteInPlace Makefile.frag \
-      --replace '$(INSTALL_ROOT)$(prefix)/share/misc/php-spx/assets/web-ui' '${placeholder "out"}/share/misc/php-spx/assets/web-ui'
-  '';
-
-  meta = {
-    changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/${version}";
-    description = "A simple & straight-to-the-point PHP profiling extension with its built-in web UI";
-    homepage = "https://github.com/NoiseByNorthwest/php-spx";
-    license = lib.licenses.php301;
-    maintainers = with lib.maintainers; [ drupol ];
-  };
-}
diff --git a/pkgs/development/php-packages/spx/default.nix b/pkgs/development/php-packages/spx/default.nix
new file mode 100644
index 000000000000..020927ccf491
--- /dev/null
+++ b/pkgs/development/php-packages/spx/default.nix
@@ -0,0 +1,32 @@
+{ buildPecl, lib, fetchFromGitHub, zlib }:
+
+let
+  version = "0.4.14";
+in buildPecl {
+  inherit version;
+  pname = "spx";
+
+  src = fetchFromGitHub {
+    owner = "NoiseByNorthwest";
+    repo = "php-spx";
+    rev = "v${version}";
+    hash = "sha256-LdR3ilknSUuNTAb9wfIpNGdaR3uwd4C47nZYRzfTfx8=";
+  };
+
+  configureFlags = [
+    "--with-zlib-dir=${zlib.dev}"
+  ];
+
+  preConfigure = ''
+    substituteInPlace Makefile.frag \
+      --replace '$(INSTALL_ROOT)$(prefix)/share/misc/php-spx/assets/web-ui' '${placeholder "out"}/share/misc/php-spx/assets/web-ui'
+  '';
+
+  meta = {
+    changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/${version}";
+    description = "A simple & straight-to-the-point PHP profiling extension with its built-in web UI";
+    homepage = "https://github.com/NoiseByNorthwest/php-spx";
+    license = lib.licenses.php301;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index cda91b8c627b..08e863c38552 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -312,8 +312,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     phalcon = callPackage ../development/php-packages/phalcon { };
 
-    php-spx = callPackage ../development/php-packages/php-spx { };
-
     pinba = callPackage ../development/php-packages/pinba { };
 
     protobuf = callPackage ../development/php-packages/protobuf { };
@@ -332,6 +330,8 @@ lib.makeScope pkgs.newScope (self: with self; {
       inherit (pkgs) darwin;
     };
 
+    spx = callPackage ../development/php-packages/spx { };
+
     sqlsrv = callPackage ../development/php-packages/sqlsrv { };
 
     ssh2 = callPackage ../development/php-packages/ssh2 { };
@@ -345,6 +345,8 @@ lib.makeScope pkgs.newScope (self: with self; {
     xdebug = callPackage ../development/php-packages/xdebug { };
 
     yaml = callPackage ../development/php-packages/yaml { };
+  } // lib.optionalAttrs config.allowAliases {
+    php-spx = throw "php-spx is deprecated, use spx instead";
   } // (
     # Core extensions
     let
