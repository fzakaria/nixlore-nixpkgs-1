From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] icmake: migrate to by-name
Date: Mon, 07 Oct 2024 15:16:57 +0000
Message-ID: <347109.patch.7b129f28c2d8@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/7b129f28c2d8c20965208d2f44d929a4d6038696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icmake/package.nix            | 46 +++++++++++++++++++
 .../tools/build-managers/icmake/default.nix   | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ic/icmake/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/icmake/default.nix

diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
new file mode 100644
index 000000000000..039d4ee6970c
--- /dev/null
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv, fetchFromGitLab, makeWrapper, gcc, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "icmake";
+  version = "9.03.01";
+
+  src = fetchFromGitLab {
+    sha256 = "05r0a69w0hv2qhjpb2bxd0lmp2vv5r2d4iggg6ly4miam0i318jy";
+    rev = version;
+    repo = "icmake";
+    owner = "fbb-git";
+  };
+
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */icmake)
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ gcc ];
+
+  preConfigure = ''
+    patchShebangs ./
+    substituteInPlace INSTALL.im --replace "usr/" ""
+  '';
+
+  buildPhase = ''
+    ./icm_prepare $out
+    ./icm_bootstrap x
+  '';
+
+  installPhase = ''
+    ./icm_install all /
+
+    wrapProgram $out/bin/icmbuild \
+     --prefix PATH : ${ncurses}/bin
+  '';
+
+  meta = with lib; {
+    description = "Program maintenance (make) utility using a C-like grammar";
+    homepage = "https://fbb-git.gitlab.io/icmake/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ pSub ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/icmake/default.nix b/pkgs/development/tools/build-managers/icmake/default.nix
deleted file mode 100644
index 039d4ee6970c..000000000000
--- a/pkgs/development/tools/build-managers/icmake/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, makeWrapper, gcc, ncurses }:
-
-stdenv.mkDerivation rec {
-  pname = "icmake";
-  version = "9.03.01";
-
-  src = fetchFromGitLab {
-    sha256 = "05r0a69w0hv2qhjpb2bxd0lmp2vv5r2d4iggg6ly4miam0i318jy";
-    rev = version;
-    repo = "icmake";
-    owner = "fbb-git";
-  };
-
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */icmake)
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ gcc ];
-
-  preConfigure = ''
-    patchShebangs ./
-    substituteInPlace INSTALL.im --replace "usr/" ""
-  '';
-
-  buildPhase = ''
-    ./icm_prepare $out
-    ./icm_bootstrap x
-  '';
-
-  installPhase = ''
-    ./icm_install all /
-
-    wrapProgram $out/bin/icmbuild \
-     --prefix PATH : ${ncurses}/bin
-  '';
-
-  meta = with lib; {
-    description = "Program maintenance (make) utility using a C-like grammar";
-    homepage = "https://fbb-git.gitlab.io/icmake/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dde197ffc78c..db89c03220f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17786,8 +17786,6 @@ with pkgs;
 
   icestorm = callPackage ../development/embedded/fpga/icestorm { };
 
-  icmake = callPackage ../development/tools/build-managers/icmake { };
-
   iconnamingutils = callPackage ../development/tools/misc/icon-naming-utils { };
 
   ikos = callPackage ../development/tools/analysis/ikos {
