From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pysol-cards: rework
Date: Sat, 13 Jul 2024 20:59:12 +0000
Message-ID: <326917.patch.956dce3007c7@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/956dce3007c70b8b0786fab673ee80e4922fcde9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- convert to new pyproject system
- get rid of rec
- get rid of nested with
- meta
  - longDescription
  - description
- add AndersonTorres as maintainer
---
 .../python-modules/pysol-cards/default.nix    | 53 +++++++++++--------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pysol-cards/default.nix b/pkgs/development/python-modules/pysol-cards/default.nix
index 2db75c3f2820..eb9137730a52 100644
--- a/pkgs/development/python-modules/pysol-cards/default.nix
+++ b/pkgs/development/python-modules/pysol-cards/default.nix
@@ -2,31 +2,42 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  six,
   random2,
+  setuptools,
+  six,
 }:
 
-buildPythonPackage rec {
-  pname = "pysol-cards";
-  version = "0.16.0";
-  format = "setuptools";
+let
+  self = buildPythonPackage {
+    pname = "pysol-cards";
+    version = "0.16.0";
+    pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "pysol_cards";
-    hash = "sha256-C4fKez+ZFVzM08/XOfc593RNb4GYIixtSToDSj1FcMM=";
-  };
+    src = fetchPypi {
+      pname = "pysol_cards";
+      inherit (self) version;
+      hash = "sha256-C4fKez+ZFVzM08/XOfc593RNb4GYIixtSToDSj1FcMM=";
+    };
+
+    build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    six
-    random2
-  ];
+    dependencies = [
+      random2
+      six
+    ];
 
-  meta = with lib; {
-    description = "Generates Solitaire deals";
-    mainProgram = "pysol_cards";
-    homepage = "https://github.com/shlomif/pysol_cards";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mwolfe ];
+    meta = {
+      homepage = "https://github.com/shlomif/pysol_cards";
+      description = "Generates Solitaire deals";
+      longDescription = ''
+        The pysol-cards python modules allow the python developer to generate
+        the initial deals of some PySol FC games. It also supports PySol legacy
+        deals and Microsoft FreeCell / Freecell Pro deals.
+      '';
+      license = lib.licenses.mit;
+      mainProgram = "pysol_cards";
+      maintainers = with lib.maintainers; [ mwolfe AndersonTorres ];
+    };
   };
-}
+in
+self
