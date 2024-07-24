From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python312Packages.spdx-lookup: use pyproject=true
Date: Wed, 24 Jul 2024 14:33:59 +0000
Message-ID: <329667.patch.c6aca4138323@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/c6aca4138323618e85f79de75fc3d53240a1a676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx-lookup/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spdx-lookup/default.nix b/pkgs/development/python-modules/spdx-lookup/default.nix
index 5da39999ace3..420ce4c68976 100644
--- a/pkgs/development/python-modules/spdx-lookup/default.nix
+++ b/pkgs/development/python-modules/spdx-lookup/default.nix
@@ -3,12 +3,14 @@
   fetchFromGitHub,
   buildPythonPackage,
   nix-update-script,
+  setuptools,
   spdx,
 }:
 
 buildPythonPackage rec {
   pname = "spdx-lookup";
   version = "0.3.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bbqsrc";
@@ -17,10 +19,15 @@ buildPythonPackage rec {
     hash = "sha256-jtzhqRAj1BWdU8AuR7Gr343mL5alLXhi+SyCkCI5AAU=";
   };
 
-  propagatedBuildInputs = [ spdx ];
+  build-system = [ setuptools ];
+
+  dependencies = [ spdx ];
 
   pythonImportsCheck = [ "spdx_lookup" ];
 
+  # upstream has no tests
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
