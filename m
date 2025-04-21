From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distgen: 1.18 -> 2.1
Date: Mon, 21 Apr 2025 18:18:29 +0000
Message-ID: <400592.patch.26ae6ccfe9d9@nixpkgs.nixlore.dev>
In-Reply-To: <400592@nixpkgs.nixlore.dev>
References: <400592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400592/commits/26ae6ccfe9d9d35d2a1ddd4334ae5892710f8489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distgen/package.nix | 34 +++++++++++++++++++----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/di/distgen/package.nix b/pkgs/by-name/di/distgen/package.nix
index fc2f68fdf22f..2cf615a79017 100644
--- a/pkgs/by-name/di/distgen/package.nix
+++ b/pkgs/by-name/di/distgen/package.nix
@@ -6,32 +6,44 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "distgen";
-  version = "1.18";
+  version = "2.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lS6OeEaPiK8Pskuoww9KwyNhKnGQ+dHhdPmZn1Igj0Q=";
+    hash = "sha256-VG9EX9LHoZamBM3PEm5qGpViK39qD+PA8vcHTzvsW+o=";
   };
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytest
-    mock
+  build-system = with python3.pkgs; [
+    setuptools
+    argparse-manpage
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     distro
     jinja2
     six
     pyyaml
   ];
 
-  checkPhase = "make test-unit PYTHON=${python3.executable}";
+  nativeCheckInputs = with python3.pkgs; [
+    pytest
+    mock
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    make test-unit PYTHON=${python3.executable}
+
+    runHook postCheck
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Templating system/generator for distributions";
     mainProgram = "dg";
-    license = licenses.gpl2Plus;
-    homepage = "https://distgen.readthedocs.io/";
-    maintainers = with maintainers; [ bachp ];
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://distgen.readthedocs.io";
+    maintainers = with lib.maintainers; [ bachp ];
   };
 }
