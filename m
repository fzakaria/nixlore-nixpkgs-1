From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ufbt: moved to by-name/uf/ufbt
Date: Sat, 23 Mar 2024 13:23:47 +0000
Message-ID: <298361.patch.a4f64aa29734@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/a4f64aa2973425cecaf2bac336884fee0cd2be79
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt/default.nix              | 31 +++++++++++++++++++
 .../tools/build-managers/ufbt/default.nix     | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufbt/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/ufbt/default.nix

diff --git a/pkgs/by-name/uf/ufbt/default.nix b/pkgs/by-name/uf/ufbt/default.nix
new file mode 100644
index 000000000000..870746f9a912
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/default.nix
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
diff --git a/pkgs/development/tools/build-managers/ufbt/default.nix b/pkgs/development/tools/build-managers/ufbt/default.nix
deleted file mode 100644
index 870746f9a912..000000000000
--- a/pkgs/development/tools/build-managers/ufbt/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e24e003d6b9..67f6b7a7fd0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40584,7 +40584,7 @@ with pkgs;
 
   uacme = callPackage ../tools/admin/uacme { };
 
-  ufbt = callPackage ../development/tools/build-managers/ufbt {
+  ufbt = callPackage ../by-name/uf/ufbt {
     inherit (python3Packages)
     buildPythonPackage setuptools setuptools-git-versioning;
   };
