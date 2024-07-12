From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 04:59:46 +0000
Message-ID: <326464.patch.e05f807d31a2@nixpkgs.nixlore.dev>
In-Reply-To: <326464@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464/commits/e05f807d31a22893d1b2fe2d4ea85c01bb41b4b8
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/qutebrowser/default.nix             | 6 ++++--
 pkgs/top-level/all-packages.nix                             | 2 --
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 358da2082c0a..9d506d7f654d 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -73,6 +73,8 @@ python3.pkgs.buildPythonApplication {
 
   postPatch = ''
     substituteInPlace qutebrowser/misc/quitter.py --subst-var-by qutebrowser "$out/bin/qutebrowser"
+    substituteInPlace misc/Makefile \
+      --replace 'setup.py install --prefix="$(PREFIX)" --optimize=1 $(SETUPTOOLSOPTS)' "-m pip install . --no-deps --prefix=$out"
 
     sed -i "s,/usr,$out,g" qutebrowser/utils/standarddir.py
   '' + lib.optionalString withPdfReader ''
@@ -82,9 +84,9 @@ python3.pkgs.buildPythonApplication {
   installPhase = ''
     runHook preInstall
 
+    export PYTHONOPTIMIZE=1
     make -f misc/Makefile \
-      PYTHON=${python3.pythonOnBuildForHost.interpreter} \
-      PREFIX=. \
+      PYTHON=${(python3.pythonOnBuildForHost.withPackages (p: [p.pip])).interpreter} \
       DESTDIR="$out" \
       DATAROOTDIR=/share \
       install
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 046a6cb88624..75032254d695 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33656,12 +33656,10 @@ with pkgs;
 
   qutebrowser = callPackage ../applications/networking/browsers/qutebrowser {
     inherit (__splicedPackages.qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
-    python3 = python311;
   };
 
   qutebrowser-qt5 = callPackage ../applications/networking/browsers/qutebrowser {
     inherit (__splicedPackages.libsForQt5) qtbase qtwebengine wrapQtAppsHook qtwayland;
-    python3 = python311;
   };
 
   qxw = callPackage ../applications/editors/qxw { };
