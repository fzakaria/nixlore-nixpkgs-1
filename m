From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] black-hole-solver: migrate to by-name, fix cross
Date: Tue, 08 Apr 2025 10:19:52 +0000
Message-ID: <397056.patch.e12c51a047bc@nixpkgs.nixlore.dev>
In-Reply-To: <397056@nixpkgs.nixlore.dev>
References: <397056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397056/commits/e12c51a047bcacf0e0ee845e5ba451f189162d0a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/black-hole-solver/package.nix | 42 ++++++++++++++++++
 pkgs/games/black-hole-solver/default.nix      | 44 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 42 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/bl/black-hole-solver/package.nix
 delete mode 100644 pkgs/games/black-hole-solver/default.nix

diff --git a/pkgs/by-name/bl/black-hole-solver/package.nix b/pkgs/by-name/bl/black-hole-solver/package.nix
new file mode 100644
index 000000000000..02e0ee253496
--- /dev/null
+++ b/pkgs/by-name/bl/black-hole-solver/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  buildPackages,
+  pkg-config,
+  python3,
+  rinutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "black-hole-solver";
+  version = "1.14.0";
+
+  src = fetchurl {
+    url = "https://fc-solve.shlomifish.org/downloads/fc-solve/${pname}-${version}.tar.xz";
+    sha256 = "sha256-XEe9CT27Fg9LCQ/WcKt8ErQ3HTmxezu9jGxKEpdVV8A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    (buildPackages.perl.withPackages (ps: [ ps.PathTiny ]))
+    pkg-config
+    python3
+  ];
+  buildInputs = [
+    rinutils
+  ];
+
+  prePatch = ''
+    patchShebangs ./scripts
+  '';
+
+  meta = {
+    description = "Solver for Solitaire variants Golf, Black Hole, and All in a Row";
+    mainProgram = "black-hole-solve";
+    homepage = "https://www.shlomifish.org/open-source/projects/black-hole-solitaire-solver/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/games/black-hole-solver/default.nix b/pkgs/games/black-hole-solver/default.nix
deleted file mode 100644
index 3e0ff95336e4..000000000000
--- a/pkgs/games/black-hole-solver/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  perl,
-  pkg-config,
-  python3,
-  rinutils,
-  PathTiny,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "black-hole-solver";
-  version = "1.14.0";
-
-  src = fetchurl {
-    url = "https://fc-solve.shlomifish.org/downloads/fc-solve/${pname}-${version}.tar.xz";
-    sha256 = "sha256-XEe9CT27Fg9LCQ/WcKt8ErQ3HTmxezu9jGxKEpdVV8A=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    perl
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    rinutils
-    PathTiny
-  ];
-
-  prePatch = ''
-    patchShebangs ./scripts
-  '';
-
-  meta = with lib; {
-    description = "Solver for Solitaire variants Golf, Black Hole, and All in a Row";
-    mainProgram = "black-hole-solve";
-    homepage = "https://www.shlomifish.org/open-source/projects/black-hole-solitaire-solver/";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf74c35eb2bf..928e219c6c87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17237,10 +17237,6 @@ with pkgs;
 
   beancount-share = callPackage ../applications/office/beancount/beancount_share.nix { };
 
-  black-hole-solver = callPackage ../games/black-hole-solver {
-    inherit (perlPackages) PathTiny;
-  };
-
   bugdom = callPackage ../games/bugdom {
     stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
     inherit (darwin.apple_sdk_11_0.frameworks) IOKit Foundation OpenGL;
