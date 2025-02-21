From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python313Packages.openshift: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:08 +0000
Message-ID: <383991.patch.bc462c101b04@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/bc462c101b0481e99e942acb6364e169ec8a207d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openshift/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/openshift/default.nix b/pkgs/development/python-modules/openshift/default.nix
index f1ea8488995b..4afdab81fee8 100644
--- a/pkgs/development/python-modules/openshift/default.nix
+++ b/pkgs/development/python-modules/openshift/default.nix
@@ -8,6 +8,7 @@
   six,
   python-string-utils,
   pytest-bdd,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
@@ -23,12 +24,7 @@ buildPythonPackage rec {
     hash = "sha256-uLfewj7M8KNs3oL1AM18sR/WhAR2mvBfqadyhR73FP0=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "kubernetes ~= 12.0" "kubernetes"
-
-    sed -i '/--cov/d' setup.cfg
-  '';
+  pythonRelaxDeps = [ "kubernetes" ];
 
   propagatedBuildInputs = [
     jinja2
@@ -42,6 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-bdd
+    pytest-cov-stub
     pytestCheckHook
   ];
 
