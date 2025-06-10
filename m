From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] potassco: Migrate to by-name
Date: Tue, 10 Jun 2025 22:38:04 +0000
Message-ID: <415711.patch.6dc461e2941f@nixpkgs.nixlore.dev>
In-Reply-To: <415711@nixpkgs.nixlore.dev>
References: <415711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415711/commits/6dc461e2941facea15849c6ebdff34bc2d5dcf86
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/potassco/clingcon.nix       | 47 -------------------
 .../science/logic/potassco/clingo.nix         | 31 ------------
 pkgs/by-name/cl/clingcon/package.nix          | 47 +++++++++++++++++++
 pkgs/by-name/cl/clingo/package.nix            | 31 ++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 78 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/potassco/clingcon.nix
 delete mode 100644 pkgs/applications/science/logic/potassco/clingo.nix
 create mode 100644 pkgs/by-name/cl/clingcon/package.nix
 create mode 100644 pkgs/by-name/cl/clingo/package.nix

diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
deleted file mode 100644
index 33521fc0248d..000000000000
--- a/pkgs/applications/science/logic/potassco/clingcon.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  clingo,
-  catch2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clingcon";
-  version = "5.2.1";
-
-  src = fetchFromGitHub {
-    owner = "potassco";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-R2kgcw8VUwhOdvPXnsahT5gnoUd5DXLqfdH++8rFoAA=";
-  };
-
-  postPatch = ''
-    cp ${catch2}/include/catch2/catch.hpp libclingcon/tests/catch.hpp
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    clingo
-  ];
-
-  cmakeFlags = [
-    "-DCLINGCON_MANAGE_RPATH=ON"
-    "-DPYCLINGCON_ENABLE=OFF"
-    "-DCLINGCON_BUILD_TESTS=ON"
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Extension of clingo to handle constraints over integers";
-    mainProgram = "clingcon";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    homepage = "https://potassco.org/";
-    downloadPage = "https://github.com/potassco/clingcon/releases/";
-    changelog = "https://github.com/potassco/clingcon/releases/tag/v${version}";
-  };
-}
diff --git a/pkgs/applications/science/logic/potassco/clingo.nix b/pkgs/applications/science/logic/potassco/clingo.nix
deleted file mode 100644
index bc799bf8ba04..000000000000
--- a/pkgs/applications/science/logic/potassco/clingo.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clingo";
-  version = "5.8.0";
-
-  src = fetchFromGitHub {
-    owner = "potassco";
-    repo = "clingo";
-    rev = "v${version}";
-    sha256 = "sha256-VhfWGAcrq4aN5Tgz84v7vLOWexsA89vRaang58SXVyI=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DCLINGO_BUILD_WITH_PYTHON=OFF" ];
-
-  meta = {
-    description = "ASP system to ground and solve logic programs";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    homepage = "https://potassco.org/";
-    downloadPage = "https://github.com/potassco/clingo/releases/";
-  };
-}
diff --git a/pkgs/by-name/cl/clingcon/package.nix b/pkgs/by-name/cl/clingcon/package.nix
new file mode 100644
index 000000000000..33521fc0248d
--- /dev/null
+++ b/pkgs/by-name/cl/clingcon/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  clingo,
+  catch2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clingcon";
+  version = "5.2.1";
+
+  src = fetchFromGitHub {
+    owner = "potassco";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-R2kgcw8VUwhOdvPXnsahT5gnoUd5DXLqfdH++8rFoAA=";
+  };
+
+  postPatch = ''
+    cp ${catch2}/include/catch2/catch.hpp libclingcon/tests/catch.hpp
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    clingo
+  ];
+
+  cmakeFlags = [
+    "-DCLINGCON_MANAGE_RPATH=ON"
+    "-DPYCLINGCON_ENABLE=OFF"
+    "-DCLINGCON_BUILD_TESTS=ON"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Extension of clingo to handle constraints over integers";
+    mainProgram = "clingcon";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    homepage = "https://potassco.org/";
+    downloadPage = "https://github.com/potassco/clingcon/releases/";
+    changelog = "https://github.com/potassco/clingcon/releases/tag/v${version}";
+  };
+}
diff --git a/pkgs/by-name/cl/clingo/package.nix b/pkgs/by-name/cl/clingo/package.nix
new file mode 100644
index 000000000000..bc799bf8ba04
--- /dev/null
+++ b/pkgs/by-name/cl/clingo/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clingo";
+  version = "5.8.0";
+
+  src = fetchFromGitHub {
+    owner = "potassco";
+    repo = "clingo";
+    rev = "v${version}";
+    sha256 = "sha256-VhfWGAcrq4aN5Tgz84v7vLOWexsA89vRaang58SXVyI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DCLINGO_BUILD_WITH_PYTHON=OFF" ];
+
+  meta = {
+    description = "ASP system to ground and solve logic programs";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    homepage = "https://potassco.org/";
+    downloadPage = "https://github.com/potassco/clingo/releases/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b49bb3710bbe..90f99db48cb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2029,10 +2029,6 @@ with pkgs;
 
   cloud-init = callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
-  clingo = callPackage ../applications/science/logic/potassco/clingo.nix { };
-
-  clingcon = callPackage ../applications/science/logic/potassco/clingcon.nix { };
-
   coloredlogs = with python3Packages; toPythonApplication coloredlogs;
 
   czkawka-full = czkawka.wrapper.override {
