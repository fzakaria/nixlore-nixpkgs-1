From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yoda: move to by-name
Date: Thu, 13 Feb 2025 23:05:55 +0000
Message-ID: <381889.patch.4880951aea16@nixpkgs.nixlore.dev>
In-Reply-To: <381889@nixpkgs.nixlore.dev>
References: <381889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381889/commits/4880951aea16680accaf7253577243b045542864
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoda/package.nix              | 81 +++++++++++++++++++
 .../libraries/physics/yoda/default.nix        | 81 -------------------
 pkgs/top-level/all-packages.nix               |  3 -
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 82 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/yo/yoda/package.nix
 delete mode 100644 pkgs/development/libraries/physics/yoda/default.nix

diff --git a/pkgs/by-name/yo/yoda/package.nix b/pkgs/by-name/yo/yoda/package.nix
new file mode 100644
index 000000000000..d6eb417897c7
--- /dev/null
+++ b/pkgs/by-name/yo/yoda/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  bash,
+  python3,
+  root,
+  makeWrapper,
+  zlib,
+  withRootSupport ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yoda";
+  version = "2.0.2";
+
+  src = fetchFromGitLab {
+    owner = "hepcedar";
+    repo = pname;
+    rev = "yoda-${version}";
+    hash = "sha256-sHvwgLH22fvdlh4oLjr4fzZ2WtBJMAlvr4Vxi9Xdf84=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    autoreconfHook
+    bash
+    cython
+    makeWrapper
+  ];
+
+  buildInputs =
+    [
+      python3
+    ]
+    ++ (with python3.pkgs; [
+      numpy
+      matplotlib
+    ])
+    ++ lib.optionals withRootSupport [
+      root
+    ];
+
+  propagatedBuildInputs = [
+    zlib
+  ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    touch pyext/yoda/*.{pyx,pxd}
+    patchShebangs .
+
+    substituteInPlace pyext/yoda/plotting/script_generator.py \
+      --replace '/usr/bin/env python' '${python3.interpreter}'
+  '';
+
+  postInstall = ''
+    patchShebangs --build $out/bin/yoda-config
+    for prog in "$out"/bin/*; do
+      wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  hardeningDisable = [ "format" ];
+
+  doInstallCheck = true;
+
+  installCheckTarget = "check";
+
+  meta = with lib; {
+    description = "Provides small set of data analysis (specifically histogramming) classes";
+    license = licenses.gpl3Only;
+    homepage = "https://yoda.hepforge.org";
+    changelog = "https://gitlab.com/hepcedar/yoda/-/blob/yoda-${version}/ChangeLog";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
deleted file mode 100644
index 581c9b4362dd..000000000000
--- a/pkgs/development/libraries/physics/yoda/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  bash,
-  python,
-  root,
-  makeWrapper,
-  zlib,
-  withRootSupport ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yoda";
-  version = "2.0.2";
-
-  src = fetchFromGitLab {
-    owner = "hepcedar";
-    repo = pname;
-    rev = "yoda-${version}";
-    hash = "sha256-sHvwgLH22fvdlh4oLjr4fzZ2WtBJMAlvr4Vxi9Xdf84=";
-  };
-
-  nativeBuildInputs = with python.pkgs; [
-    autoreconfHook
-    bash
-    cython
-    makeWrapper
-  ];
-
-  buildInputs =
-    [
-      python
-    ]
-    ++ (with python.pkgs; [
-      numpy
-      matplotlib
-    ])
-    ++ lib.optionals withRootSupport [
-      root
-    ];
-
-  propagatedBuildInputs = [
-    zlib
-  ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    touch pyext/yoda/*.{pyx,pxd}
-    patchShebangs .
-
-    substituteInPlace pyext/yoda/plotting/script_generator.py \
-      --replace '/usr/bin/env python' '${python.interpreter}'
-  '';
-
-  postInstall = ''
-    patchShebangs --build $out/bin/yoda-config
-    for prog in "$out"/bin/*; do
-      wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  hardeningDisable = [ "format" ];
-
-  doInstallCheck = true;
-
-  installCheckTarget = "check";
-
-  meta = with lib; {
-    description = "Provides small set of data analysis (specifically histogramming) classes";
-    license = licenses.gpl3Only;
-    homepage = "https://yoda.hepforge.org";
-    changelog = "https://gitlab.com/hepcedar/yoda/-/blob/yoda-${version}/ChangeLog";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1fad5c7dcd1..d9e0ac03ab52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17422,9 +17422,6 @@ with pkgs;
     imagemagick = graphicsmagick-imagemagick-compat;
   };
 
-  yoda = callPackage ../development/libraries/physics/yoda {
-    python = python3;
-  };
   yoda-with-root = lowPrio (yoda.override {
     withRootSupport = true;
   });
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 856f229a15d8..bf8346e038fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18597,7 +18597,7 @@ self: super: with self; {
 
   yfinance = callPackage ../development/python-modules/yfinance { };
 
-  yoda = toPythonModule (pkgs.yoda.override { inherit python; });
+  yoda = toPythonModule (pkgs.yoda.override { python3 = python; });
 
   yolink-api = callPackage ../development/python-modules/yolink-api { };
 
