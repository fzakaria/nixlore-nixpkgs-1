From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.docutils: use finalAttrs
Date: Sat, 12 Dec 2026 15:19:29 +0000
Message-ID: <601400.patch.44b677f8c090@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/44b677f8c090b5cc6f52fa96a42d1f8ca910d102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151929.jXcprKn_5otkzRNrVziT6MH0H_6x9ikmuHhcm5mFqjQ@z>

---
 .../python-modules/docutils/default.nix       | 95 +++++++++----------
 1 file changed, 46 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 72d0155dce70..3f6aeebef56f 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -10,53 +10,50 @@
 # Note: this package is used to build LLVM’s documentation, which is part of the Darwin stdenv.
 # It cannot use `fetchgit` because that would pull curl into the bootstrap, which is disallowed.
 
-let
-  self = buildPythonPackage rec {
-    pname = "docutils";
-    version = "0.23.1";
-    pyproject = true;
-
-    src = fetchurl {
-      url = "mirror://sourceforge/docutils/docutils-${version}.tar.gz";
-      hash = "sha256-ioOsiBDkEii28g6WoYOr0kYKF1f3jiYD49SzH+fSliI=";
-    };
-
-    build-system = [ flit-core_3 ];
-
-    # infinite recursion via sphinx and pillow
-    doCheck = false;
-    passthru.tests.pytest = self.overridePythonAttrs { doCheck = true; };
-
-    nativeCheckInputs = [ pillow ];
-
-    checkPhase = ''
-      runHook preCheck
-      ${python.interpreter} test/alltests.py
-      runHook postCheck
-    '';
-
-    # Create symlinks lacking a ".py" suffix, many programs depend on these names
-    postFixup = ''
-      for f in $out/bin/*.py; do
-        ln -s $(basename $f) $out/bin/$(basename $f .py)
-      done
-    '';
-
-    pythonImportsCheck = [ "docutils" ];
-
-    meta = {
-      description = "Python Documentation Utilities";
-      homepage = "http://docutils.sourceforge.net/";
-      changelog = "https://sourceforge.net/projects/docutils/files/docutils/${version}";
-      license = with lib.licenses; [
-        publicDomain
-        bsd2
-        psfl
-        gpl3Plus
-      ];
-      maintainers = with lib.maintainers; [ jherland ];
-      mainProgram = "docutils";
-    };
+buildPythonPackage (finalAttrs: {
+  pname = "docutils";
+  version = "0.23.1";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/docutils/docutils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ioOsiBDkEii28g6WoYOr0kYKF1f3jiYD49SzH+fSliI=";
   };
-in
-self
+
+  build-system = [ flit-core_3 ];
+
+  # infinite recursion via sphinx and pillow
+  doCheck = false;
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs { doInstallCheck = true; };
+
+  nativeCheckInputs = [ pillow ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} test/alltests.py
+    runHook postCheck
+  '';
+
+  # Create symlinks lacking a ".py" suffix, many programs depend on these names
+  postFixup = ''
+    for f in $out/bin/*.py; do
+      ln -s $(basename $f) $out/bin/$(basename $f .py)
+    done
+  '';
+
+  pythonImportsCheck = [ "docutils" ];
+
+  meta = {
+    description = "Python Documentation Utilities";
+    homepage = "http://docutils.sourceforge.net/";
+    changelog = "https://sourceforge.net/projects/docutils/files/docutils/${finalAttrs.version}";
+    license = with lib.licenses; [
+      publicDomain
+      bsd2
+      psfl
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "docutils";
+  };
+})
