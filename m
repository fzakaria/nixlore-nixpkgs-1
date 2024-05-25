From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.apricot-select: move scikit-learn and torchvision to dependencies
Date: Sat, 25 May 2024 22:56:30 +0000
Message-ID: <314707.patch.b28f7c5303a1@nixpkgs.nixlore.dev>
In-Reply-To: <314707@nixpkgs.nixlore.dev>
References: <314707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314707/commits/b28f7c5303a1ccb8a0d73b91df415b6d86c8eb9d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are needed when building the package, not just during the checkPhase. This can be observed by setting
doCheck to false.
---
 pkgs/development/python-modules/apricot-select/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
index b50707e96e6f..20d47913d19b 100644
--- a/pkgs/development/python-modules/apricot-select/default.nix
+++ b/pkgs/development/python-modules/apricot-select/default.nix
@@ -37,15 +37,15 @@ buildPythonPackage rec {
   dependencies = [
     numba
     numpy
+    scikit-learn
     scipy
+    torchvision
     tqdm
   ];
 
   nativeCheckInputs = [
     pynose
     pytestCheckHook
-    scikit-learn
-    torchvision
   ];
 
   pythonImportsCheck = [ "apricot" ];
