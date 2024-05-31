From: "vglfr" <vf.velt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.jupyterlab-execute-time: review fixes
Date: Fri, 31 May 2024 19:50:31 +0000
Message-ID: <316237.patch.90cb9fa187df@nixpkgs.nixlore.dev>
In-Reply-To: <316237@nixpkgs.nixlore.dev>
References: <316237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316237/commits/90cb9fa187df144d5dfe32cc0f7f027346223159
X-GitHub-Login: vglfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterlab-execute-time/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
index ae14143627ef..8af2907fe092 100644
--- a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
       --replace '"jupyterlab~=4.0.0"' ""
   '';
 
-  nativeBuildInputs = [
+  dependencies = [
     jupyterlab
     jupyter-packaging
   ];
@@ -32,10 +32,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jupyterlab_execute_time" ];
 
-  meta = with lib; {
-    description = "A JupyterLab extension for displaying cell timings";
+  meta = {
+    description = "JupyterLab extension for displaying cell timings";
     homepage = "https://github.com/deshaw/jupyterlab-execute-time";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ vglfr ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.vglfr ];
   };
 }
