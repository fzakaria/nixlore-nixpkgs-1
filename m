From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpkgconf: migrate to by-name
Date: Fri, 24 Nov 2023 18:36:01 +0000
Message-ID: <269692.patch.865edde4f218@nixpkgs.nixlore.dev>
In-Reply-To: <269692@nixpkgs.nixlore.dev>
References: <269692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269692/commits/865edde4f218c5fd6f03b1a59dc793aafd11facf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix        | 61 +++++++++++++++++++
 .../tools/misc/pkgconf/default.nix            | 61 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 63 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/li/libpkgconf/package.nix
 delete mode 100644 pkgs/development/tools/misc/pkgconf/default.nix

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
new file mode 100644
index 000000000000..f58bcd4b5edf
--- /dev/null
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, removeReferencesTo
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pkgconf";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "https://distfiles.dereferenced.org/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Jm1YYe5RxSvHECk6HTZiKuFtBI1x7FYDSgLrnPlnd2E=";
+  };
+
+  outputs = [ "out" "lib" "dev" "man" "doc" ];
+
+  nativeBuildInputs = [ removeReferencesTo ];
+
+  enableParallelBuilding = true;
+
+  # Debian has outputs like these too
+  # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
+  # remove those references
+  postFixup = ''
+    remove-references-to \
+      -t "${placeholder "out"}" \
+      "${placeholder "lib"}"/lib/*
+    remove-references-to \
+      -t "${placeholder "dev"}" \
+      "${placeholder "lib"}"/lib/* \
+      "${placeholder "out"}"/bin/*
+  ''
+  # Move back share/aclocal. Yes, this normally goes in the dev output for good
+  # reason, but in this case the dev output is for the `libpkgconf` library,
+  # while the aclocal stuff is for the tool. The tool is already for use during
+  # development, so there is no reason to have separate "dev-bin" and "dev-lib"
+  # outputs or something.
+  + ''
+    mv ${placeholder "dev"}/share ${placeholder "out"}
+  '';
+
+  meta = {
+    homepage = "https://github.com/pkgconf/pkgconf";
+    description = "Package compiler and linker metadata toolkit";
+    longDescription = ''
+      pkgconf is a program which helps to configure compiler and linker flags
+      for development libraries. It is similar to pkg-config from
+      freedesktop.org.
+
+      libpkgconf is a library which provides access to most of pkgconf's
+      functionality, to allow other tooling such as compilers and IDEs to
+      discover and use libraries configured by pkgconf.
+    '';
+    changelog = "https://github.com/pkgconf/pkgconf/blob/pkgconf-${finalAttrs.version}/NEWS";
+    license = lib.licenses.isc;
+    mainProgram = "pkgconf";
+    maintainers = with lib.maintainers; [ zaninime AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
deleted file mode 100644
index f58bcd4b5edf..000000000000
--- a/pkgs/development/tools/misc/pkgconf/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, removeReferencesTo
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pkgconf";
-  version = "2.1.0";
-
-  src = fetchurl {
-    url = "https://distfiles.dereferenced.org/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Jm1YYe5RxSvHECk6HTZiKuFtBI1x7FYDSgLrnPlnd2E=";
-  };
-
-  outputs = [ "out" "lib" "dev" "man" "doc" ];
-
-  nativeBuildInputs = [ removeReferencesTo ];
-
-  enableParallelBuilding = true;
-
-  # Debian has outputs like these too
-  # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
-  # remove those references
-  postFixup = ''
-    remove-references-to \
-      -t "${placeholder "out"}" \
-      "${placeholder "lib"}"/lib/*
-    remove-references-to \
-      -t "${placeholder "dev"}" \
-      "${placeholder "lib"}"/lib/* \
-      "${placeholder "out"}"/bin/*
-  ''
-  # Move back share/aclocal. Yes, this normally goes in the dev output for good
-  # reason, but in this case the dev output is for the `libpkgconf` library,
-  # while the aclocal stuff is for the tool. The tool is already for use during
-  # development, so there is no reason to have separate "dev-bin" and "dev-lib"
-  # outputs or something.
-  + ''
-    mv ${placeholder "dev"}/share ${placeholder "out"}
-  '';
-
-  meta = {
-    homepage = "https://github.com/pkgconf/pkgconf";
-    description = "Package compiler and linker metadata toolkit";
-    longDescription = ''
-      pkgconf is a program which helps to configure compiler and linker flags
-      for development libraries. It is similar to pkg-config from
-      freedesktop.org.
-
-      libpkgconf is a library which provides access to most of pkgconf's
-      functionality, to allow other tooling such as compilers and IDEs to
-      discover and use libraries configured by pkgconf.
-    '';
-    changelog = "https://github.com/pkgconf/pkgconf/blob/pkgconf-${finalAttrs.version}/NEWS";
-    license = lib.licenses.isc;
-    mainProgram = "pkgconf";
-    maintainers = with lib.maintainers; [ zaninime AndersonTorres ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ceb5ff5180b7..434166227783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19775,12 +19775,12 @@ with pkgs;
 
   pmccabe = callPackage ../development/tools/misc/pmccabe { };
 
-  pkgconf-unwrapped = callPackage ../development/tools/misc/pkgconf { };
+  pkgconf-unwrapped = libpkgconf;
+
   pkgconf = callPackage ../build-support/pkg-config-wrapper {
     pkg-config = pkgconf-unwrapped;
     baseBinName = "pkgconf";
   };
-  libpkgconf = pkgconf-unwrapped;
 
   pkg-config-unwrapped = callPackage ../development/tools/misc/pkg-config { };
   pkg-config = callPackage ../build-support/pkg-config-wrapper {
