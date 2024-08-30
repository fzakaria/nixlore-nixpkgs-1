From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fscryptctl: move to by-name
Date: Fri, 30 Aug 2024 07:23:45 +0000
Message-ID: <338344.patch.4e49df05ed42@nixpkgs.nixlore.dev>
In-Reply-To: <338344@nixpkgs.nixlore.dev>
References: <338344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338344/commits/4e49df05ed42a11de3fb0313d466ebb32cea09cf
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/fs/fscryptctl/package.nix        | 48 +++++++++++++++++++
 pkgs/os-specific/linux/fscryptctl/default.nix | 48 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 48 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/fs/fscryptctl/package.nix
 delete mode 100644 pkgs/os-specific/linux/fscryptctl/default.nix

diff --git a/pkgs/by-name/fs/fscryptctl/package.nix b/pkgs/by-name/fs/fscryptctl/package.nix
new file mode 100644
index 000000000000..053be640d45b
--- /dev/null
+++ b/pkgs/by-name/fs/fscryptctl/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pandoc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fscryptctl";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fscryptctl";
+    rev = "v${version}";
+    hash = "sha256-5suEdSpX8alDkSnSnyiIjUmZq98eK0ZPVAtDKhOs65c=";
+  };
+
+  nativeBuildInputs = [ pandoc ];
+
+  strictDeps = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Small C tool for Linux filesystem encryption";
+    mainProgram = "fscryptctl";
+    longDescription = ''
+      fscryptctl is a low-level tool written in C that handles raw keys and
+      manages policies for Linux filesystem encryption, specifically the
+      "fscrypt" kernel interface which is supported by the ext4, f2fs, and
+      UBIFS filesystems.
+      fscryptctl is mainly intended for embedded systems which can't use the
+      full-featured fscrypt tool, or for testing or experimenting with the
+      kernel interface to Linux filesystem encryption. fscryptctl does not
+      handle key generation, key stretching, key wrapping, or PAM integration.
+      Most users should use the fscrypt tool instead, which supports these
+      features and generally is much easier to use.
+      As fscryptctl is intended for advanced users, you should read the kernel
+      documentation for filesystem encryption before using fscryptctl.
+    '';
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/google/fscryptctl/blob/master/NEWS.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ primeos ];
+  };
+}
diff --git a/pkgs/os-specific/linux/fscryptctl/default.nix b/pkgs/os-specific/linux/fscryptctl/default.nix
deleted file mode 100644
index 053be640d45b..000000000000
--- a/pkgs/os-specific/linux/fscryptctl/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pandoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fscryptctl";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "fscryptctl";
-    rev = "v${version}";
-    hash = "sha256-5suEdSpX8alDkSnSnyiIjUmZq98eK0ZPVAtDKhOs65c=";
-  };
-
-  nativeBuildInputs = [ pandoc ];
-
-  strictDeps = true;
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = {
-    description = "Small C tool for Linux filesystem encryption";
-    mainProgram = "fscryptctl";
-    longDescription = ''
-      fscryptctl is a low-level tool written in C that handles raw keys and
-      manages policies for Linux filesystem encryption, specifically the
-      "fscrypt" kernel interface which is supported by the ext4, f2fs, and
-      UBIFS filesystems.
-      fscryptctl is mainly intended for embedded systems which can't use the
-      full-featured fscrypt tool, or for testing or experimenting with the
-      kernel interface to Linux filesystem encryption. fscryptctl does not
-      handle key generation, key stretching, key wrapping, or PAM integration.
-      Most users should use the fscrypt tool instead, which supports these
-      features and generally is much easier to use.
-      As fscryptctl is intended for advanced users, you should read the kernel
-      documentation for filesystem encryption before using fscryptctl.
-    '';
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/google/fscryptctl/blob/master/NEWS.md";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4be7ec3ca2cd..9fa187fa9b29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26203,7 +26203,6 @@ with pkgs;
 
   evdev-proto = callPackage ../os-specific/bsd/freebsd/evdev-proto { };
 
-  fscryptctl = callPackage ../os-specific/linux/fscryptctl { };
   # unstable until the first 1.x release
   fscrypt-experimental = callPackage ../os-specific/linux/fscrypt { };
 
