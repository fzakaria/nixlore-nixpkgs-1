From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disarchive: rename from guile-disarchive, fix program
Date: Fri, 27 Oct 2023 17:27:31 +0000
Message-ID: <263820.patch.f128c2a5a764@nixpkgs.nixlore.dev>
In-Reply-To: <263820@nixpkgs.nixlore.dev>
References: <263820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263820/commits/f128c2a5a764b1cb0098efc9c3735c0dccb582ae
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disarchive/package.nix       | 64 ++++++++++++++++++++
 pkgs/by-name/gu/guile-disarchive/package.nix | 52 ----------------
 pkgs/by-name/gu/guix/package.nix             |  6 +-
 pkgs/top-level/aliases.nix                   |  1 +
 4 files changed, 68 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/di/disarchive/package.nix
 delete mode 100644 pkgs/by-name/gu/guile-disarchive/package.nix

diff --git a/pkgs/by-name/di/disarchive/package.nix b/pkgs/by-name/di/disarchive/package.nix
new file mode 100644
index 000000000000..9bc24e531552
--- /dev/null
+++ b/pkgs/by-name/di/disarchive/package.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, lib
+, fetchurl
+, guile
+, autoreconfHook
+, guile-gcrypt
+, guile-lzma
+, guile-quickcheck
+, makeWrapper
+, pkg-config
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "disarchive";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://files.ngyro.com/disarchive/disarchive-${version}.tar.gz";
+    hash = "sha256-Agt7v5HTpaskXuYmMdGDRIolaqCHUpwd/CfbZCe9Ups=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    guile-gcrypt
+    guile-lzma
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    guile
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    guile-gcrypt
+    guile-lzma
+  ];
+
+  doCheck = !stdenv.isDarwin;
+
+  nativeCheckInputs = [
+    guile-quickcheck
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/disarchive \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+  '';
+
+  meta = with lib; {
+    description = "Disassemble software into data and metadata";
+    homepage = "https://ngyro.com/software/disarchive.html";
+    license = licenses.gpl3Plus;
+    mainProgram = "disarchive";
+    maintainers = with maintainers; [ foo-dogsquared ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-disarchive/package.nix b/pkgs/by-name/gu/guile-disarchive/package.nix
deleted file mode 100644
index f01047db34c5..000000000000
--- a/pkgs/by-name/gu/guile-disarchive/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, guile
-, autoreconfHook
-, guile-gcrypt
-, guile-lzma
-, guile-quickcheck
-, pkg-config
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-disarchive";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "https://files.ngyro.com/disarchive/disarchive-${version}.tar.gz";
-    hash = "sha256-Agt7v5HTpaskXuYmMdGDRIolaqCHUpwd/CfbZCe9Ups=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    guile
-    guile-lzma
-    pkg-config
-  ];
-
-  buildInputs = [
-    guile
-    zlib
-  ];
-
-  propagatedBuildInputs = [
-    guile-gcrypt
-    guile-lzma
-  ];
-
-  nativeCheckInputs = [ guile-quickcheck ];
-
-  doCheck = !stdenv.isDarwin;
-
-  meta = with lib; {
-    description = "Disassemble software into data and metadata";
-    homepage = "https://ngyro.com/software/disarchive.html";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ foo-dogsquared ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index 5d45033b72fc..e20a969f8347 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -2,11 +2,11 @@
 , stdenv
 , fetchurl
 , autoreconfHook
+, disarchive
 , git
 , glibcLocales
 , guile
 , guile-avahi
-, guile-disarchive
 , guile-gcrypt
 , guile-git
 , guile-gnutls
@@ -49,11 +49,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
+    disarchive
     git
     glibcLocales
     guile
     guile-avahi
-    guile-disarchive
     guile-gcrypt
     guile-git
     guile-gnutls
@@ -82,8 +82,8 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
+    disarchive
     guile-avahi
-    guile-disarchive
     guile-gcrypt
     guile-git
     guile-gnutls
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5dc11a345a6d..6674896d874e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -336,6 +336,7 @@ mapAliases ({
   gr-rds = throw "'gr-rds' has been renamed to/replaced by 'gnuradio3_7.pkgs.rds'"; # Converted to throw 2023-09-10
   grub2_full = grub2; # Added 2022-11-18
   grub = throw "grub1 was removed after not being maintained upstream for a decade. Please switch to another bootloader"; # Added 2023-04-11
+  guile-disarchive = disarchive; # Added 2023-10-27
   guile-lint = throw "'guile-lint' has been removed, please use 'guild lint' instead"; # Added 2023-10-16
 
   ### H ###
