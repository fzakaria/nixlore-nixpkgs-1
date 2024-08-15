From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] microdnf: move to by-name
Date: Thu, 15 Aug 2024 01:25:29 +0000
Message-ID: <334740.patch.d1f4d7004963@nixpkgs.nixlore.dev>
In-Reply-To: <334740@nixpkgs.nixlore.dev>
References: <334740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334740/commits/d1f4d70049637219fd682cbdac3ad6647eef5f7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/mi/microdnf/package.nix          | 52 +++++++++++++++++++
 .../package-management/microdnf/default.nix   | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/mi/microdnf/package.nix
 delete mode 100644 pkgs/tools/package-management/microdnf/default.nix

diff --git a/pkgs/by-name/mi/microdnf/package.nix b/pkgs/by-name/mi/microdnf/package.nix
new file mode 100644
index 000000000000..ec9a1daf5945
--- /dev/null
+++ b/pkgs/by-name/mi/microdnf/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gettext,
+  libdnf,
+  pkg-config,
+  glib,
+  libpeas,
+  libsmartcols,
+  help2man,
+  zchunk,
+  pcre2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "microdnf";
+  version = "3.10.0";
+
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-R7jOeH6pw/THLXxLezp2AmE8lUBagKMRJ0XfXgdLi2E=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    gettext
+    help2man
+  ];
+
+  buildInputs = [
+    libdnf
+    glib
+    libpeas
+    libsmartcols
+    zchunk
+    pcre2.dev
+  ];
+
+  meta = {
+    description = "Lightweight implementation of dnf in C";
+    homepage = "https://github.com/rpm-software-management/microdnf";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ rb2k ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "microdnf";
+  };
+}
diff --git a/pkgs/tools/package-management/microdnf/default.nix b/pkgs/tools/package-management/microdnf/default.nix
deleted file mode 100644
index ec9a1daf5945..000000000000
--- a/pkgs/tools/package-management/microdnf/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gettext,
-  libdnf,
-  pkg-config,
-  glib,
-  libpeas,
-  libsmartcols,
-  help2man,
-  zchunk,
-  pcre2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "microdnf";
-  version = "3.10.0";
-
-  src = fetchFromGitHub {
-    owner = "rpm-software-management";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-R7jOeH6pw/THLXxLezp2AmE8lUBagKMRJ0XfXgdLi2E=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    gettext
-    help2man
-  ];
-
-  buildInputs = [
-    libdnf
-    glib
-    libpeas
-    libsmartcols
-    zchunk
-    pcre2.dev
-  ];
-
-  meta = {
-    description = "Lightweight implementation of dnf in C";
-    homepage = "https://github.com/rpm-software-management/microdnf";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ rb2k ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "microdnf";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2031b4382b9..d89ae58bcf93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10324,8 +10324,6 @@ with pkgs;
 
   microbin = callPackage ../servers/microbin { };
 
-  microdnf = callPackage ../tools/package-management/microdnf { };
-
   microplane = callPackage ../tools/misc/microplane { };
 
   microserver = callPackage ../servers/microserver { };
