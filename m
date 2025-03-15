From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible-later: migrate to writableTmpDirAsHomeHook
Date: Sat, 15 Mar 2025 12:08:47 +0000
Message-ID: <390118.patch.5ba3e374e92d@nixpkgs.nixlore.dev>
In-Reply-To: <390118@nixpkgs.nixlore.dev>
References: <390118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390118/commits/5ba3e374e92df38472327c8d0095b9e5b8210f3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/later.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/ansible/later.nix b/pkgs/tools/admin/ansible/later.nix
index 64283d689ada..2c626708b9b9 100644
--- a/pkgs/tools/admin/ansible/later.nix
+++ b/pkgs/tools/admin/ansible/later.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -43,14 +44,11 @@ python3Packages.buildPythonApplication rec {
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "ansiblelater" ];
 
-  preCheck = ''
-    export HOME="$TMPDIR"
-  '';
-
   meta = {
     description = "Best practice scanner for Ansible roles and playbooks";
     homepage = "https://github.com/thegeeklab/ansible-later";
