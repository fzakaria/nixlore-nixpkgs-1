From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] npiet: cleanup
Date: Sat, 10 Aug 2024 20:38:50 +0000
Message-ID: <333766.patch.909bf7941353@nixpkgs.nixlore.dev>
In-Reply-To: <333766@nixpkgs.nixlore.dev>
References: <333766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333766/commits/909bf7941353ee5bf95e24736a3db806369406c4
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move to pkgs/by-name
- Format
- Use `finalAttrs` instead of `rec` for passing the `version` to `fetchurl`
- Use `hash` instead of `sha256` for `fetchurl`
- Use `--replace-fail` instead of `--replace` for `substituteInPlace`
- Add `strictDeps = true`
- Use `lib` directly in `meta` instead of using `with lib;`
- Add `meta.changelog`
- Add `meta.mainProgram`
---
 pkgs/by-name/np/npiet/package.nix             | 54 +++++++++++++++++++
 .../interpreters/npiet/default.nix            | 45 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/np/npiet/package.nix
 delete mode 100644 pkgs/development/interpreters/npiet/default.nix

diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
new file mode 100644
index 000000000000..c6fe0aa19403
--- /dev/null
+++ b/pkgs/by-name/np/npiet/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gd,
+  giflib,
+  groff,
+  libpng,
+  tk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "npiet";
+  version = "1.3f";
+
+  src = fetchurl {
+    url = "https://www.bertnase.de/npiet/npiet-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Le2FYGKr1zWZ6F4edozmvGC6LbItx9aptidj3KBLhVo=";
+  };
+
+  buildInputs = [
+    gd
+    giflib
+    libpng
+  ];
+
+  nativeBuildInputs = [ groff ];
+
+  postPatch = ''
+    # malloc.h is not needed because stdlib.h is already included.
+    # On macOS, malloc.h does not even exist, resulting in an error.
+    substituteInPlace npiet-foogol.c \
+      --replace-fail '#include <malloc.h>' ""
+
+    substituteInPlace npietedit \
+      --replace-fail 'exec wish' 'exec ${tk}/bin/wish'
+  '';
+
+  strictDeps = true;
+
+  meta = {
+    description = "Interpreter for piet programs. Also includes npietedit and npiet-foogol";
+    longDescription = ''
+      npiet is an interpreter for the piet programming language.
+      Instead of text, piet programs are pictures. Commands are determined based on changes in color.
+    '';
+    homepage = "https://www.bertnase.de/npiet/";
+    changelog = "https://www.bertnase.de/npiet/ChangeLog";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    mainProgram = "npiet";
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+})
diff --git a/pkgs/development/interpreters/npiet/default.nix b/pkgs/development/interpreters/npiet/default.nix
deleted file mode 100644
index bcd546c514c0..000000000000
--- a/pkgs/development/interpreters/npiet/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, gd
-, giflib
-, groff
-, libpng
-, tk
-}:
-
-stdenv.mkDerivation rec {
-  pname = "npiet";
-  version = "1.3f";
-
-  src = fetchurl {
-    url = "https://www.bertnase.de/npiet/npiet-${version}.tar.gz";
-    sha256 = "sha256-Le2FYGKr1zWZ6F4edozmvGC6LbItx9aptidj3KBLhVo=";
-  };
-
-  buildInputs = [ gd giflib libpng ];
-
-  nativeBuildInputs = [ groff ];
-
-  postPatch = ''
-    # malloc.h is not needed because stdlib.h is already included.
-    # On macOS, malloc.h does not even exist, resulting in an error.
-    substituteInPlace npiet-foogol.c \
-        --replace '#include <malloc.h>' ""
-
-    substituteInPlace npietedit \
-        --replace 'exec wish' 'exec ${tk}/bin/wish'
-  '';
-
-  meta = with lib; {
-    description = "Interpreter for piet programs. Also includes npietedit and npiet-foogol";
-    longDescription = ''
-      npiet is an interpreter for the piet programming language.
-      Instead of text, piet programs are pictures. Commands are determined based on changes in color.
-    '';
-    homepage = "https://www.bertnase.de/npiet/";
-    license = licenses.gpl2Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5abbc65131f9..52af67c91587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10833,8 +10833,6 @@ with pkgs;
 
   npapi_sdk = callPackage ../development/libraries/npapi-sdk { };
 
-  npiet = callPackage ../development/interpreters/npiet { };
-
   npth = callPackage ../development/libraries/npth { };
 
   nmap-formatter = callPackage ../tools/security/nmap-formatter { };
