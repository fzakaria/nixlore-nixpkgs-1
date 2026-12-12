From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysigma: 2.4.0 -> 2.4.0
Date: Sat, 12 Dec 2026 12:52:17 +0000
Message-ID: <601329.patch.c3952858ddc7@nixpkgs.nixlore.dev>
In-Reply-To: <601329@nixpkgs.nixlore.dev>
References: <601329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601329/commits/c3952858ddc70c4d2ef8e046b2b4fdc9724fe1cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v2.4.0
---
 pkgs/development/python-modules/pysigma/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 974da2938e77..dfb573593e0e 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -19,17 +19,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma";
-  version = "2.1.2";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jg2ESiZCCsA1JJZPypCARgU/7U8cm0wnofZyb1QLVfM=";
+    hash = "sha256-S1ndFHhn3LLr8ugodS5C9afpQU37zX22SOdGaiKrou4=";
   };
 
-  pythonRelaxDeps = [ "types-pyyaml" ];
+  pythonRelaxDeps = [
+    "packaging"
+    "types-pyyaml"
+  ];
 
   build-system = [ poetry-core ];
 
