From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gramps: clean up, drop old builder
Date: Sun, 28 Jan 2024 23:35:13 +0000
Message-ID: <284637.patch.76db8612d3a2@nixpkgs.nixlore.dev>
In-Reply-To: <284637@nixpkgs.nixlore.dev>
References: <284637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284637/commits/76db8612d3a229b337568168d1bfa1decde51f34
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gramps/default.nix | 72 +++++++++++------------
 1 file changed, 35 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 7539b22087c3..9f7b3db6178e 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -21,13 +21,22 @@
 }:
 
 let
-  inherit (pythonPackages) python buildPythonApplication;
+  inherit (pythonPackages) python buildPythonApplication pythonOlder;
 in
 buildPythonApplication rec {
   version = "5.1.6";
   pname = "gramps";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps";
+    rev = "v${version}";
+    hash = "sha256-BerkDXdFYfZ3rV5AeMo/uk53IN2U5z4GFs757Ar26v0=";
+  };
+
   nativeBuildInputs = [
     wrapGAppsHook
     intltool
@@ -36,12 +45,14 @@ buildPythonApplication rec {
     pythonPackages.setuptools
   ];
 
-  nativeCheckInputs = [
-    glibcLocales
-    pythonPackages.jsonschema
-    pythonPackages.mock
-    pythonPackages.lxml
-  ];
+  dontWrapGApps = true;
+
+  nativeCheckInputs = [ glibcLocales ] ++ (with pythonPackages; [
+    unittestCheckHook
+    jsonschema
+    mock
+    lxml
+  ]);
 
   buildInputs = [ gtk3 pango gexiv2 ]
     # Map support
@@ -52,14 +63,7 @@ buildPythonApplication rec {
     ++ lib.optional enableGhostscript ghostscript
   ;
 
-  src = fetchFromGitHub {
-    owner = "gramps-project";
-    repo = "gramps";
-    rev = "v${version}";
-    hash = "sha256-BerkDXdFYfZ3rV5AeMo/uk53IN2U5z4GFs757Ar26v0=";
-  };
-
-  pythonPath = with pythonPackages; [
+  propagatedBuildInputs = with pythonPackages; [
     bsddb3
     pyicu
     pygobject3
@@ -75,34 +79,27 @@ buildPythonApplication rec {
     })
   ];
 
-  # Same installPhase as in buildPythonApplication but without --old-and-unmanageble
-  # install flag.
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/${python.sitePackages}"
-
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-
-    ${python}/bin/${python.executable} setup.py install \
-      --install-lib=$out/${python.sitePackages} \
-      --prefix="$out"
-
-    eapth="$out/${python.sitePackages}/easy-install.pth"
-    if [ -e "$eapth" ]; then
-        # move colliding easy_install.pth to specifically named one
-        mv "$eapth" $(dirname "$eapth")/${pname}-${version}.pth
-    fi
-
-    rm -f "$out/${python.sitePackages}"/site.py*
+  # fix bug with resolving the resource-path - remove next release
+  postPatch = ''
+    substituteInPlace gramps/gen/utils/resourcepath.py \
+        --replace-fail "fp.readline()" "fp.readline().rstrip()"
+  '';
 
-    runHook postInstall
+  # tell gramps where the share directory is - remove next release
+  postInstall = ''
+    echo $out/share > $out/${python.sitePackages}/gramps/gen/utils/resource-path
   '';
 
   preCheck = ''
     export HOME=$TMPDIR
   '';
 
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
   # https://github.com/NixOS/nixpkgs/issues/149812
   # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
   strictDeps = false;
@@ -110,8 +107,9 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Genealogy software";
     homepage = "https://gramps-project.org";
+    mainProgram = "gramps";
     maintainers = with maintainers; [ jk pinpox ];
-    changelog = "https://github.com/gramps-project/gramps/blob/v${version}/ChangeLog";
+    changelog = "https://github.com/gramps-project/gramps/blob/${src.rev}/ChangeLog";
     longDescription = ''
       Every person has their own story but they are also part of a collective
       family history. Gramps gives you the ability to record the many details of
