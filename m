From: =?utf-8?q?Roberto_Abdelkader_Mart=C3=ADnez_P=C3=A9rez?= <robertomartinezp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: fix eval
Date: Thu, 03 Apr 2025 11:38:07 +0000
Message-ID: <395733.patch.1f2a4f818e84@nixpkgs.nixlore.dev>
In-Reply-To: <395733@nixpkgs.nixlore.dev>
References: <395733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395733/commits/1f2a4f818e848540d4d645d9e3ab2b6fa105b5cb
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awsume/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index 1916ebaf1f45..21c0f6e07885 100644
--- a/pkgs/tools/admin/awsume/default.nix
+++ b/pkgs/tools/admin/awsume/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python,
   installShellFiles,
   buildPythonApplication,
   fetchFromGitHub,
@@ -25,7 +25,10 @@ buildPythonApplication rec {
 
   AWSUME_SKIP_ALIAS_SETUP = 1;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    python
+  ];
 
   propagatedBuildInputs = [
     colorama
@@ -44,9 +47,9 @@ buildPythonApplication rec {
 
   postInstall = ''
     installShellCompletion --cmd awsume \
-      --bash <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
-      --zsh <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
-      --fish <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
+      --bash <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
+      --zsh <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
+      --fish <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
 
     rm -f $out/bin/awsume.bat
   '';
