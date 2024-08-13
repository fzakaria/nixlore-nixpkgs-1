From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.proxmoxer: 2.0.1 -> 2.1.0
Date: Tue, 13 Aug 2024 12:56:22 +0000
Message-ID: <334378.patch.074fc8fc4228@nixpkgs.nixlore.dev>
In-Reply-To: <334378@nixpkgs.nixlore.dev>
References: <334378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334378/commits/074fc8fc42288ccd1fedc543d7fb202327ac12e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/proxmoxer/proxmoxer/compare/refs/tags/2.0.1...2.1.0

Changelog: https://github.com/proxmoxer/proxmoxer/releases/tag/2.1.0
---
 .../python-modules/proxmoxer/default.nix      | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index 229634d64d59..8f3ff8621fc8 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -8,23 +8,26 @@
   requests,
   requests-toolbelt,
   responses,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "proxmoxer";
-  version = "2.0.1";
-  format = "setuptools";
+  version = "2.1.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "proxmoxer";
+    repo = "proxmoxer";
     rev = "refs/tags/${version}";
-    hash = "sha256-kwD6yJhVTaVAAUVA6k4r6HZy4w+MPDF7DfJBS8wGE/c=";
+    hash = "sha256-bwNv9eBuatMAWZ/ZOoF4VUZFIYAxJDEEwGQaAwPWcHY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     paramiko
     requests
   ];
@@ -40,6 +43,11 @@ buildPythonPackage rec {
     "tests/test_openssh.py"
   ];
 
+  disabledTests = [
+    # Tests require openssh_wrapper which is outdated and not available
+    "test_repr_openssh"
+  ];
+
   pythonImportsCheck = [ "proxmoxer" ];
 
   meta = with lib; {
