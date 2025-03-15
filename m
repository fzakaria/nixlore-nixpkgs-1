From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible-later: relax python-json-logger
Date: Sat, 15 Mar 2025 12:08:46 +0000
Message-ID: <390118.patch.b5371140da06@nixpkgs.nixlore.dev>
In-Reply-To: <390118@nixpkgs.nixlore.dev>
References: <390118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390118/commits/b5371140da0692a55cd73988d2bc09c76a0b1c6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/later.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
index 14fa7e514ab2..64283d689ada 100644
--- a/pkgs/tools/admin/ansible/later.nix
+++ b/pkgs/tools/admin/ansible/later.nix
@@ -11,11 +11,13 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
-    repo = pname;
+    repo = "ansible-later";
     tag = "v${version}";
     hash = "sha256-4ZHCnLeG5gr0UtKQLU+6xnTxUbxnLcmDd51Psnaa42I=";
   };
 
+  pythonRelaxDeps = [ "python-json-logger" ];
+
   build-system = with python3Packages; [
     poetry-core
     poetry-dynamic-versioning
@@ -43,9 +45,7 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "ansiblelater"
-  ];
+  pythonImportsCheck = [ "ansiblelater" ];
 
   preCheck = ''
     export HOME="$TMPDIR"
@@ -53,10 +53,10 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Best practice scanner for Ansible roles and playbooks";
-    mainProgram = "ansible-later";
     homepage = "https://github.com/thegeeklab/ansible-later";
     changelog = "https://github.com/thegeeklab/ansible-later/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tboerger ];
+    mainProgram = "ansible-later";
   };
 }
