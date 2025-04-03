From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: enable tests, add optional dependencies, cleanup
Date: Thu, 03 Apr 2025 22:09:24 +0000
Message-ID: <395873.patch.f8ee25623143@nixpkgs.nixlore.dev>
In-Reply-To: <395873@nixpkgs.nixlore.dev>
References: <395873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395873/commits/f8ee256231430a76d15a3908de06cb114a60fac1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awsume/default.nix | 55 ++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index 98cba0c23403..7763ab6376cd 100644
--- a/pkgs/tools/admin/awsume/default.nix
+++ b/pkgs/tools/admin/awsume/default.nix
@@ -4,36 +4,51 @@
   installShellFiles,
   buildPythonApplication,
   fetchFromGitHub,
+  bash,
   boto3,
   colorama,
   psutil,
   pluggy,
+  pytestCheckHook,
+  levenshtein,
   pyyaml,
   setuptools,
+  writableTmpDirAsHomeHook,
+  xmltodict,
 }:
 
 buildPythonApplication rec {
   pname = "awsume";
   version = "4.5.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trek10inc";
     repo = "awsume";
-    rev = version;
-    sha256 = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
+    tag = version;
+    hash = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
   };
 
-  AWSUME_SKIP_ALIAS_SETUP = 1;
+  env.AWSUME_SKIP_ALIAS_SETUP = 1;
 
   nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = [
+  buildInputs = [
+    bash
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     colorama
     boto3
     psutil
     pluggy
+    levenshtein
     pyyaml
-    setuptools
+    xmltodict
   ];
 
   postPatch = ''
@@ -43,21 +58,35 @@ buildPythonApplication rec {
   '';
 
   postInstall = ''
+    patchShebangs --update --host $out/bin/awsume
     installShellCompletion --cmd awsume \
-      --bash <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
-      --zsh <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
-      --fish <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
+      --bash <(PYTHONPATH=./awsume/configure ${python.pythonOnBuildForHost.interpreter} -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
+      --zsh <(PYTHONPATH=./awsume/configure ${python.pythonOnBuildForHost.interpreter} -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
+      --fish <(PYTHONPATH=./awsume/configure ${python.pythonOnBuildForHost.interpreter} -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
 
     rm -f $out/bin/awsume.bat
   '';
 
-  doCheck = false;
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # rely on configuration setup in $HOME
+    "test_safe_print"
+    "test_safe_print_color"
+    "test_safe_print_end"
+    "test_safe_print_ignore_color_on_windows"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Utility for easily assuming AWS IAM roles from the command line";
-    homepage = "https://github.com/trek10inc/awsume";
-    license = [ licenses.mit ];
+    homepage = "https://awsu.me/";
+    license = [ lib.licenses.mit ];
     mainProgram = "awsume";
-    maintainers = [ maintainers.nilp0inter ];
+    maintainers = [ lib.maintainers.nilp0inter ];
   };
 }
