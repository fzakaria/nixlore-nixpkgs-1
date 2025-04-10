From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcard: 0.16.1 -> 1.0.0
Date: Thu, 10 Apr 2025 08:15:01 +0000
Message-ID: <397614.patch.eafc0af8b7fc@nixpkgs.nixlore.dev>
In-Reply-To: <397614@nixpkgs.nixlore.dev>
References: <397614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397614/commits/eafc0af8b7fc6427bcd56bf584e6f7cc5b6ad6bd
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcard/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 16568030e235..a039468de570 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -4,27 +4,24 @@
   fetchFromGitLab,
   pytestCheckHook,
   python-dateutil,
-  pythonAtLeast,
   pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "vcard";
-  version = "0.16.1";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitLab {
     owner = "engmark";
     repo = "vcard";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-cz1WF8LQsyJwcVKMSWmFb6OB/JWyfc2FgcOT3jJ45Cg=";
+    tag = "v${version}";
+    hash = "sha256-c6lj4sCXlQd5Bh5RLuZUIaTirVHtkRfYUAUtZI+1MeI=";
   };
 
-  pythonRelaxDeps = [ "python-dateutil" ];
-
   build-system = [ setuptools ];
 
   dependencies = [ python-dateutil ];
