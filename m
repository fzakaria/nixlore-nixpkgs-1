From: "alejandro-angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.unifi-ap: fix failing build
Date: Sun, 03 Nov 2024 16:55:48 +0000
Message-ID: <353431.patch.cd291219a861@nixpkgs.nixlore.dev>
In-Reply-To: <353431@nixpkgs.nixlore.dev>
References: <353431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353431/commits/cd291219a861c4482bf9f65c753b74b5b3f28dc0
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unifi-ap/default.nix          | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/unifi-ap/default.nix b/pkgs/development/python-modules/unifi-ap/default.nix
index f5bfb6088bc0..767b83e87bdd 100644
--- a/pkgs/development/python-modules/unifi-ap/default.nix
+++ b/pkgs/development/python-modules/unifi-ap/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   setuptools,
   paramiko,
+  pythonRelaxDepsHook,
 }:
-
 buildPythonPackage rec {
   pname = "unifi-ap";
   version = "0.0.1";
@@ -18,19 +18,15 @@ buildPythonPackage rec {
     hash = "sha256-dEaDRcQEx+n+zvxVHD58B1AdFj004L76AtVDesnP+gQ=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   pythonRelaxDeps = [ "paramiko" ];
 
-  dependencies = [
-    paramiko
-  ];
+  dependencies = [ paramiko ];
 
-  pythonImportsCheck = [
-    "unifi_ap"
-  ];
+  pythonImportsCheck = [ "unifi_ap" ];
 
   doCheck = false; # no tests
 
