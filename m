From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.finetuning-scheduler: 2.4.0 -> 2.5.0
Date: Fri, 20 Dec 2024 14:53:06 +0000
Message-ID: <366841.patch.e8931b352658@nixpkgs.nixlore.dev>
In-Reply-To: <366841@nixpkgs.nixlore.dev>
References: <366841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366841/commits/e8931b35265851e294cbab0a529f9930c16392b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/speediedan/finetuning-scheduler/compare/v2.4.0...v2.5.0

Changelog:
https://github.com/speediedan/finetuning-scheduler/releases/tag/v2.5.0
---
 .../finetuning-scheduler/default.nix          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 808c8e1ab696..35a5a3cbe02c 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -12,20 +12,22 @@
 
 buildPythonPackage rec {
   pname = "finetuning-scheduler";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-uSFGZseSJv519LpaddO6yP6AsIMZutEA0Y7Yr+mEWTQ=";
+    tag = "v${version}";
+    hash = "sha256-neeSATQwAaYN1QGBUXphqqJp9lP3HG2OH4aLdt1cOho=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "pytorch-lightning"
+  ];
+
   dependencies = [
     pytorch-lightning
     torch
@@ -54,10 +56,12 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch Lightning extension for foundation model experimentation with flexible fine-tuning schedules";
     homepage = "https://finetuning-scheduler.readthedocs.io";
-    changelog = "https://github.com/speediedan/finetuning-scheduler/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/speediedan/finetuning-scheduler/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
-    # "No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package" at import time:
-    broken = stdenv.hostPlatform.isDarwin;
+    badPlatforms = [
+      # "No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package" at import time:
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
