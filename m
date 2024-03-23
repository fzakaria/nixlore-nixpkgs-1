From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ufbt: fixed package.nix
Date: Sat, 23 Mar 2024 13:23:48 +0000
Message-ID: <298361.patch.4d28b7efc50a@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/4d28b7efc50aeb6c4eda889a608ae2ca9c486f90
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  1 +
 pkgs/by-name/uf/ufbt/default.nix | 31 -------------------------------
 pkgs/by-name/uf/ufbt/package.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +-
 4 files changed, 33 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/uf/ufbt/default.nix
 create mode 100644 pkgs/by-name/uf/ufbt/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3a4d901e7bc4..c1c7754c2e14 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3756,6 +3756,7 @@
   CodeRadu = {
     github = "CodeRadu";
     githubId = 47945947;
+    name = "Radu";
   };
   codifryed = {
     email = "gb@guyboldon.com";
diff --git a/pkgs/by-name/uf/ufbt/default.nix b/pkgs/by-name/uf/ufbt/default.nix
deleted file mode 100644
index 870746f9a912..000000000000
--- a/pkgs/by-name/uf/ufbt/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, buildPythonPackage, fetchPypi, makeWrapper, setuptools, setuptools-git-versioning, flipperzero-toolchain }:
-
-buildPythonPackage rec {
-  pname = "ufbt";
-  version = "0.2.5";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1zxxiklijx9r4557iw6qnf1vhdzavs3i1rba4w9a4pzr56jkq0m5";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  propagatedBuildInputs = [ setuptools setuptools-git-versioning ];
-
-  postInstall = ''
-    wrapProgram $out/bin/ufbt \
-      --set FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain
-  '';
-
-  meta = with lib;
-    {
-      description = "uFBT is a cross-platform tool for building applications for Flipper Zero. It is a simplified version of Flipper Build Tool (FBT).";
-      mainProgram = "ufbt";
-      homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
-      license = licenses.gpl3;
-      maintainers = with maintainers; [ CodeRadu ];
-      platforms = platforms.linux;
-    };
-}
diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
new file mode 100644
index 000000000000..870746f9a912
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, makeWrapper, setuptools, setuptools-git-versioning, flipperzero-toolchain }:
+
+buildPythonPackage rec {
+  pname = "ufbt";
+  version = "0.2.5";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1zxxiklijx9r4557iw6qnf1vhdzavs3i1rba4w9a4pzr56jkq0m5";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ setuptools setuptools-git-versioning ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ufbt \
+      --set FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain
+  '';
+
+  meta = with lib;
+    {
+      description = "uFBT is a cross-platform tool for building applications for Flipper Zero. It is a simplified version of Flipper Build Tool (FBT).";
+      mainProgram = "ufbt";
+      homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ CodeRadu ];
+      platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67f6b7a7fd0a..cc2ad294e22b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40584,7 +40584,7 @@ with pkgs;
 
   uacme = callPackage ../tools/admin/uacme { };
 
-  ufbt = callPackage ../by-name/uf/ufbt {
+  ufbt = callPackage ../by-name/uf/ufbt/package.nix {
     inherit (python3Packages)
     buildPythonPackage setuptools setuptools-git-versioning;
   };
