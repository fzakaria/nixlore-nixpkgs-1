From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] bisoncpp: migrate to by-name
Date: Mon, 07 Oct 2024 15:16:54 +0000
Message-ID: <347109.patch.7242ec593a35@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/7242ec593a357e7ff28eaa66e76128a2ef999e0a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisoncpp/package.nix          | 56 +++++++++++++++++++
 .../tools/parsing/bisonc++/default.nix        | 56 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/bi/bisoncpp/package.nix
 delete mode 100644 pkgs/development/tools/parsing/bisonc++/default.nix

diff --git a/pkgs/by-name/bi/bisoncpp/package.nix b/pkgs/by-name/bi/bisoncpp/package.nix
new file mode 100644
index 000000000000..16d8e13cdfda
--- /dev/null
+++ b/pkgs/by-name/bi/bisoncpp/package.nix
@@ -0,0 +1,56 @@
+{lib, stdenv, fetchurl, fetchFromGitLab
+, yodl, icmake, flexcpp, bobcat
+}:
+stdenv.mkDerivation rec {
+  pname = "bisonc++";
+  version = "6.04.00";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "fbb-git";
+    repo = "bisoncpp";
+    rev = "6.04.00";
+    hash = "sha256:0aa9bij4g08ilsk6cgrbgi03vyhqr9fn6j2164sjin93m63212wl";
+  };
+
+  buildInputs = [ bobcat ];
+
+  nativeBuildInputs = [ yodl icmake flexcpp ];
+
+  setSourceRoot = ''
+    sourceRoot="$(echo */bisonc++)"
+  '';
+
+  gpl = fetchurl {
+    url = "https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt";
+    sha256 = "sha256:0hq6i0dm4420825fdm0lnnppbil6z67ls67n5kgjcd912dszjxw1";
+  };
+
+  postPatch = ''
+    substituteInPlace INSTALL.im --replace /usr $out
+    patchShebangs .
+    for file in $(find documentation -type f); do
+      substituteInPlace "$file" --replace /usr/share/common-licenses/GPL ${gpl}
+      substituteInPlace "$file" --replace /usr $out
+    done
+  '';
+
+  buildPhase = ''
+    ./build program
+    ./build man
+    ./build manual
+  '';
+
+  installPhase = ''
+    ./build install x
+  '';
+
+  meta = with lib; {
+    description = "Parser generator like bison, but it generates C++ code";
+    mainProgram = "bisonc++";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
+    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
+  };
+}
diff --git a/pkgs/development/tools/parsing/bisonc++/default.nix b/pkgs/development/tools/parsing/bisonc++/default.nix
deleted file mode 100644
index 16d8e13cdfda..000000000000
--- a/pkgs/development/tools/parsing/bisonc++/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{lib, stdenv, fetchurl, fetchFromGitLab
-, yodl, icmake, flexcpp, bobcat
-}:
-stdenv.mkDerivation rec {
-  pname = "bisonc++";
-  version = "6.04.00";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.com";
-    owner = "fbb-git";
-    repo = "bisoncpp";
-    rev = "6.04.00";
-    hash = "sha256:0aa9bij4g08ilsk6cgrbgi03vyhqr9fn6j2164sjin93m63212wl";
-  };
-
-  buildInputs = [ bobcat ];
-
-  nativeBuildInputs = [ yodl icmake flexcpp ];
-
-  setSourceRoot = ''
-    sourceRoot="$(echo */bisonc++)"
-  '';
-
-  gpl = fetchurl {
-    url = "https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt";
-    sha256 = "sha256:0hq6i0dm4420825fdm0lnnppbil6z67ls67n5kgjcd912dszjxw1";
-  };
-
-  postPatch = ''
-    substituteInPlace INSTALL.im --replace /usr $out
-    patchShebangs .
-    for file in $(find documentation -type f); do
-      substituteInPlace "$file" --replace /usr/share/common-licenses/GPL ${gpl}
-      substituteInPlace "$file" --replace /usr $out
-    done
-  '';
-
-  buildPhase = ''
-    ./build program
-    ./build man
-    ./build manual
-  '';
-
-  installPhase = ''
-    ./build install x
-  '';
-
-  meta = with lib; {
-    description = "Parser generator like bison, but it generates C++ code";
-    mainProgram = "bisonc++";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e3544a864e6..dde197ffc78c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17155,8 +17155,6 @@ with pkgs;
 
   bison = callPackage ../development/tools/parsing/bison { };
 
-  bisoncpp = callPackage ../development/tools/parsing/bisonc++ { };
-
   black = with python3Packages; toPythonApplication black;
 
   blackfire = callPackage ../development/tools/misc/blackfire { };
