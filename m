From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-plantuml-filter: 0.1.2 -> 0.1.5
Date: Tue, 20 May 2025 20:43:59 +0000
Message-ID: <409189.patch.7140a4123c69@nixpkgs.nixlore.dev>
In-Reply-To: <409189@nixpkgs.nixlore.dev>
References: <409189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409189/commits/7140a4123c691dc6d66eaa756cb45c9e2fe7d851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pandoc-plantuml-filter/default.nix   | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix b/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
index d90cb0e52f97..e484a68d852f 100644
--- a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
+++ b/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
@@ -1,28 +1,34 @@
 {
+  lib,
   buildPythonApplication,
   fetchPypi,
+  setuptools,
+  setuptools-scm,
   pandocfilters,
-  lib,
 }:
 
 buildPythonApplication rec {
   pname = "pandoc-plantuml-filter";
-  version = "0.1.2";
+  version = "0.1.5";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "08673mfwxsw6s52mgglbdz7ybb68svqyr3s9w97d7rifbwvvc9ia";
+    hash = "sha256-9qXeIZuCu44m9EoPCPL7MgEboEwN91OylLfbkwhkZYQ=";
   };
 
-  propagatedBuildInputs = [
-    pandocfilters
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  meta = with lib; {
+  dependencies = [ pandocfilters ];
+
+  meta = {
     homepage = "https://github.com/timofurrer/pandoc-plantuml-filter";
     description = "Pandoc filter which converts PlantUML code blocks to PlantUML images";
-    license = licenses.mit;
-    maintainers = with maintainers; [ cmcdragonkai ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cmcdragonkai ];
     mainProgram = "pandoc-plantuml";
   };
 }
