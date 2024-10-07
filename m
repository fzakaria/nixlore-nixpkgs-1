From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] yodl: migrate to by-name
Date: Mon, 07 Oct 2024 15:16:49 +0000
Message-ID: <347109.patch.e5958ccd0658@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/e5958ccd06586e1884f1146c1efd25e8190c9812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yodl/package.nix             | 52 ++++++++++++++++++++
 pkgs/development/tools/misc/yodl/default.nix | 52 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/yo/yodl/package.nix
 delete mode 100644 pkgs/development/tools/misc/yodl/default.nix

diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
new file mode 100644
index 000000000000..d8e5bd26b39d
--- /dev/null
+++ b/pkgs/by-name/yo/yodl/package.nix
@@ -0,0 +1,52 @@
+{ lib, stdenv, fetchFromGitLab, perl, icmake, util-linux }:
+
+stdenv.mkDerivation rec {
+  pname = "yodl";
+  version = "4.03.03";
+
+  nativeBuildInputs = [ icmake ];
+
+  buildInputs = [ perl ];
+
+  src = fetchFromGitLab {
+    hash = "sha256-MeD/jjhwoiWTb/G8pHrnEEX22h+entPr9MhJ6WHO3DM=";
+    rev = version;
+    repo = "yodl";
+    owner = "fbb-git";
+  };
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */yodl)
+  '';
+
+  preConfigure = ''
+    patchShebangs ./build
+    patchShebangs scripts/
+    substituteInPlace INSTALL.im --replace /usr $out
+    substituteInPlace macros/rawmacros/startdoc.pl --replace /usr/bin/perl ${perl}/bin/perl
+    substituteInPlace scripts/yodl2whatever.in --replace getopt ${util-linux}/bin/getopt
+  '';
+
+  # Set TERM because icmbuild calls tput.
+  TERM = "xterm";
+
+  buildPhase = ''
+    ./build programs
+    ./build macros
+    ./build man
+  '';
+
+  installPhase = ''
+    ./build install programs
+    ./build install macros
+    ./build install man
+  '';
+
+  meta = with lib; {
+    description = "Package that implements a pre-document language and tools to process it";
+    homepage = "https://fbb-git.gitlab.io/yodl/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ pSub ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/yodl/default.nix b/pkgs/development/tools/misc/yodl/default.nix
deleted file mode 100644
index d8e5bd26b39d..000000000000
--- a/pkgs/development/tools/misc/yodl/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, perl, icmake, util-linux }:
-
-stdenv.mkDerivation rec {
-  pname = "yodl";
-  version = "4.03.03";
-
-  nativeBuildInputs = [ icmake ];
-
-  buildInputs = [ perl ];
-
-  src = fetchFromGitLab {
-    hash = "sha256-MeD/jjhwoiWTb/G8pHrnEEX22h+entPr9MhJ6WHO3DM=";
-    rev = version;
-    repo = "yodl";
-    owner = "fbb-git";
-  };
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */yodl)
-  '';
-
-  preConfigure = ''
-    patchShebangs ./build
-    patchShebangs scripts/
-    substituteInPlace INSTALL.im --replace /usr $out
-    substituteInPlace macros/rawmacros/startdoc.pl --replace /usr/bin/perl ${perl}/bin/perl
-    substituteInPlace scripts/yodl2whatever.in --replace getopt ${util-linux}/bin/getopt
-  '';
-
-  # Set TERM because icmbuild calls tput.
-  TERM = "xterm";
-
-  buildPhase = ''
-    ./build programs
-    ./build macros
-    ./build man
-  '';
-
-  installPhase = ''
-    ./build install programs
-    ./build install macros
-    ./build install man
-  '';
-
-  meta = with lib; {
-    description = "Package that implements a pre-document language and tools to process it";
-    homepage = "https://fbb-git.gitlab.io/yodl/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac40c890cd23..77f98434ac77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18757,8 +18757,6 @@ with pkgs;
 
   yo = callPackage ../development/tools/yo { };
 
-  yodl = callPackage ../development/tools/misc/yodl { };
-
   yourkit-java = callPackage ../by-name/yo/yourkit-java/package.nix {
     jre = jdk17;
   };
