From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.monai: 1.4.0 -> 1.5.0
Date: Sat, 14 Jun 2025 14:31:11 +0000
Message-ID: <416705.patch.f463eec5cd4c@nixpkgs.nixlore.dev>
In-Reply-To: <416705@nixpkgs.nixlore.dev>
References: <416705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416705/commits/f463eec5cd4c4aa83689a0a18fe8c7fc385bad48
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monai/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index e36ca37f3342..2b46ecb02d93 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "monai";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,11 +22,15 @@ buildPythonPackage rec {
     owner = "Project-MONAI";
     repo = "MONAI";
     tag = version;
-    hash = "sha256-PovYyRLgoYwxqGeCBpWxX/kdClYtYK1bgy8yRa9eue8=";
+    hash = "sha256-SUZSWChO0oQlLblPwmCg2zt2Jp5QnpM1CXWnMiOiLhw=";
     # note: upstream consistently seems to modify the tag shortly after release,
     # so best to wait a few days before updating
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'torch>=2.4.1, <2.7.0' 'torch'
+  '';
+
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES;
   '';
@@ -44,7 +48,7 @@ buildPythonPackage rec {
     torch
   ];
 
-  pythonRelaxDeps = [ "numpy" ]; # supported; see https://github.com/Project-MONAI/MONAI/pull/7857
+  pythonRelaxDeps = [ "torch" ];
 
   env.BUILD_MONAI = 1;
 
