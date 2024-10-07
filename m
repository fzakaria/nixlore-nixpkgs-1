From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] flexcpp: migrate to by-name
Date: Mon, 07 Oct 2024 15:16:51 +0000
Message-ID: <347109.patch.a45e9b8ceb11@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/a45e9b8ceb1160c64ee10f70862b4179a0abc0b8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexcpp/package.nix           | 48 +++++++++++++++++++
 .../tools/parsing/flexc++/default.nix         | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/fl/flexcpp/package.nix
 delete mode 100644 pkgs/development/tools/parsing/flexc++/default.nix

diff --git a/pkgs/by-name/fl/flexcpp/package.nix b/pkgs/by-name/fl/flexcpp/package.nix
new file mode 100644
index 000000000000..1a56818b4d65
--- /dev/null
+++ b/pkgs/by-name/fl/flexcpp/package.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchFromGitHub, bobcat, icmake, yodl }:
+
+stdenv.mkDerivation rec {
+  pname = "flexc++";
+  version = "2.05.00";
+
+  src = fetchFromGitHub {
+    sha256 = "0s25d9jsfsqvm34rwf48cxwz23aq1zja3cqlzfz3z33p29wwazwz";
+    rev = version;
+    repo = "flexcpp";
+    owner = "fbb-git";
+  };
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */flexc++)
+  '';
+
+  buildInputs = [ bobcat ];
+  nativeBuildInputs = [ icmake yodl ];
+
+  postPatch = ''
+    substituteInPlace INSTALL.im --replace /usr $out
+    patchShebangs .
+  '';
+
+  buildPhase = ''
+    ./build man
+    ./build manual
+    ./build program
+  '';
+
+  installPhase = ''
+    ./build install x
+  '';
+
+  meta = with lib; {
+    description = "C++ tool for generating lexical scanners";
+    mainProgram = "flexc++";
+    longDescription = ''
+      Flexc++ was designed after `flex'. Flexc++ offers a cleaner class design
+      and requires simpler specification files than offered by flex's C++
+      option.
+    '';
+    homepage = "https://fbb-git.github.io/flexcpp/";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/parsing/flexc++/default.nix b/pkgs/development/tools/parsing/flexc++/default.nix
deleted file mode 100644
index 1a56818b4d65..000000000000
--- a/pkgs/development/tools/parsing/flexc++/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, bobcat, icmake, yodl }:
-
-stdenv.mkDerivation rec {
-  pname = "flexc++";
-  version = "2.05.00";
-
-  src = fetchFromGitHub {
-    sha256 = "0s25d9jsfsqvm34rwf48cxwz23aq1zja3cqlzfz3z33p29wwazwz";
-    rev = version;
-    repo = "flexcpp";
-    owner = "fbb-git";
-  };
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */flexc++)
-  '';
-
-  buildInputs = [ bobcat ];
-  nativeBuildInputs = [ icmake yodl ];
-
-  postPatch = ''
-    substituteInPlace INSTALL.im --replace /usr $out
-    patchShebangs .
-  '';
-
-  buildPhase = ''
-    ./build man
-    ./build manual
-    ./build program
-  '';
-
-  installPhase = ''
-    ./build install x
-  '';
-
-  meta = with lib; {
-    description = "C++ tool for generating lexical scanners";
-    mainProgram = "flexc++";
-    longDescription = ''
-      Flexc++ was designed after `flex'. Flexc++ offers a cleaner class design
-      and requires simpler specification files than offered by flex's C++
-      option.
-    '';
-    homepage = "https://fbb-git.github.io/flexcpp/";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77f98434ac77..9e3544a864e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17656,8 +17656,6 @@ with pkgs;
 
   flexibee = callPackage ../applications/office/flexibee { };
 
-  flexcpp = callPackage ../development/tools/parsing/flexc++ { };
-
   geis = callPackage ../development/libraries/geis { };
 
   gi-docgen = callPackage ../development/tools/documentation/gi-docgen { };
