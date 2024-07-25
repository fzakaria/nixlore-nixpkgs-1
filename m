From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] coz: move to by-name
Date: Thu, 25 Jul 2024 20:40:07 +0000
Message-ID: <329997.patch.af16288ebb02@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/af16288ebb02b9053d9e083343129bd9f61c8006
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coz/package.nix               | 57 +++++++++++++++++++
 .../tools/analysis/coz/default.nix            | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/co/coz/package.nix
 delete mode 100644 pkgs/development/tools/analysis/coz/default.nix

diff --git a/pkgs/by-name/co/coz/package.nix b/pkgs/by-name/co/coz/package.nix
new file mode 100644
index 000000000000..2938a60b46de
--- /dev/null
+++ b/pkgs/by-name/co/coz/package.nix
@@ -0,0 +1,57 @@
+{ lib, stdenv
+, fetchFromGitHub
+, libelfin
+, ncurses
+, python3
+, python3Packages
+, makeWrapper
+}:
+stdenv.mkDerivation rec {
+  pname = "coz";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "plasma-umass";
+    repo = "coz";
+    rev = version;
+    sha256 = "0val36yw987b1558iiyk3nqg0yy5k9y5wh49v91zj3cs58mmfyhc";
+  };
+
+  postPatch = ''
+    sed -i -e '/pid_t gettid/,+2d' libcoz/ccutil/thread.h
+  '';
+
+  postConfigure = ''
+    # This is currently hard-coded. Will be fixed in the next release.
+    sed -e "s|/usr/lib/|$out/lib/|" -i ./coz
+  '';
+
+  nativeBuildInputs = [
+    ncurses
+    makeWrapper
+    python3Packages.wrapPython
+  ];
+
+  buildInputs = [
+    libelfin
+    (python3.withPackages (p: [ p.docutils ]))
+  ];
+
+  installPhase = ''
+    mkdir -p $out/share/man/man1
+    make install prefix=$out
+
+    # fix executable includes
+    chmod -x $out/include/coz.h
+
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    homepage = "https://github.com/plasma-umass/coz";
+    description = "Profiler based on casual profiling";
+    mainProgram = "coz";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/coz/default.nix b/pkgs/development/tools/analysis/coz/default.nix
deleted file mode 100644
index 2938a60b46de..000000000000
--- a/pkgs/development/tools/analysis/coz/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, libelfin
-, ncurses
-, python3
-, python3Packages
-, makeWrapper
-}:
-stdenv.mkDerivation rec {
-  pname = "coz";
-  version = "0.2.1";
-
-  src = fetchFromGitHub {
-    owner = "plasma-umass";
-    repo = "coz";
-    rev = version;
-    sha256 = "0val36yw987b1558iiyk3nqg0yy5k9y5wh49v91zj3cs58mmfyhc";
-  };
-
-  postPatch = ''
-    sed -i -e '/pid_t gettid/,+2d' libcoz/ccutil/thread.h
-  '';
-
-  postConfigure = ''
-    # This is currently hard-coded. Will be fixed in the next release.
-    sed -e "s|/usr/lib/|$out/lib/|" -i ./coz
-  '';
-
-  nativeBuildInputs = [
-    ncurses
-    makeWrapper
-    python3Packages.wrapPython
-  ];
-
-  buildInputs = [
-    libelfin
-    (python3.withPackages (p: [ p.docutils ]))
-  ];
-
-  installPhase = ''
-    mkdir -p $out/share/man/man1
-    make install prefix=$out
-
-    # fix executable includes
-    chmod -x $out/include/coz.h
-
-    wrapPythonPrograms
-  '';
-
-  meta = {
-    homepage = "https://github.com/plasma-umass/coz";
-    description = "Profiler based on casual profiling";
-    mainProgram = "coz";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7de06696d9a7..000a2fd498da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40107,8 +40107,6 @@ with pkgs;
 
   qubes-core-vchan-xen = callPackage ../applications/qubes/qubes-core-vchan-xen { };
 
-  coz = callPackage ../development/tools/analysis/coz { };
-
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
   gortr = callPackage ../servers/gortr { };
