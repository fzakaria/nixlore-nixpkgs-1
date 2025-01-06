From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fava: 1.29 -> 1.30.1
Date: Mon, 06 Jan 2025 20:10:26 +0000
Message-ID: <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/b236f1fbb60c6484b2cfaa7945a4833d13de8240
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fava/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
index cf346b7c3640..a7069764ea38 100644
--- a/pkgs/by-name/fa/fava/package.nix
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "fava";
-  version = "1.29";
+  version = "1.30.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UZZ142FchYXqPtHb6EWnKjV+xtJ0Gvu+SovTH6+kVn8=";
+    hash = "sha256-69Wx9/H7nLDPZP9LOUnDJngY9YTCcr+oQ0E6+xeIWPE=";
   };
 
   postPatch = ''
@@ -24,11 +24,12 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     babel
     beancount
+    beangulp
+    beanquery
     cheroot
     click
     flask
     flask-babel
-    jaraco-functools
     jinja2
     markdown2
     ply
@@ -39,17 +40,22 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
+  env = {
+    # Disable some tests when building with beancount2
+    SNAPSHOT_IGNORE = lib.versions.major python3Packages.beancount.version == "2";
+  };
+
   preCheck = ''
     export HOME=$TEMPDIR
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Web interface for beancount";
     mainProgram = "fava";
     homepage = "https://beancount.github.io/fava";
     changelog = "https://beancount.github.io/fava/changelog.html";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       bhipple
       sigmanificient
     ];
