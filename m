From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.mammoth: use `addBinToPathHook` hook
Date: Wed, 18 Dec 2024 17:06:03 +0000
Message-ID: <366231.patch.fdbb29b5e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <366231@nixpkgs.nixlore.dev>
References: <366231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366231/commits/fdbb29b5e0f7d1819060c842432c116498c2af5e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mammoth/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
index edb1a5299e50..8c470ce7da12 100644
--- a/pkgs/development/python-modules/mammoth/default.nix
+++ b/pkgs/development/python-modules/mammoth/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   cobble,
+  addBinToPathHook,
   funk,
   pytestCheckHook,
   spur,
@@ -35,16 +36,13 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mammoth" ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     funk
     pytestCheckHook
     spur
     tempman
   ];
 
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
   passthru.updateScripts = gitUpdater { };
 
   meta = {
