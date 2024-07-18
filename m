From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 24.2.2 -> 24.7.0
Date: Thu, 18 Jul 2024 15:52:22 +0000
Message-ID: <328209.patch.94077e28e331@nixpkgs.nixlore.dev>
In-Reply-To: <328209@nixpkgs.nixlore.dev>
References: <328209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328209/commits/94077e28e3315d0ed00a08a8817cd65ab65eb87c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ansible/ansible-lint/compare/v24.2.2...v24.7.0
(cherry picked from commit e1e2481e8ba27b86c92f290e953c27a830de761b)
---
 pkgs/tools/admin/ansible/lint.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/ansible/lint.nix b/pkgs/tools/admin/ansible/lint.nix
index e3ff67eda963..c73acccbb08c 100644
--- a/pkgs/tools/admin/ansible/lint.nix
+++ b/pkgs/tools/admin/ansible/lint.nix
@@ -6,12 +6,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ansible-lint";
-  version = "24.2.2";
+  version = "24.7.0";
   format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6ElHbhUC435aRsJijJkyYM5GS995dRljc13MtoMFGX4=";
+    inherit version;
+    pname = "ansible_lint";
+    hash = "sha256-yi7cfk6AzxnfSyjL9MEY92HObN1qXvnIVh5FTtevWiQ=";
   };
 
   postPatch = ''
@@ -36,6 +37,7 @@ python3.pkgs.buildPythonApplication rec {
     ansible-compat
     black
     filelock
+    importlib-metadata
     jsonschema
     packaging
     pyyaml
