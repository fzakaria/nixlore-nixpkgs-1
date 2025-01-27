From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python312Packages.pkginfo: disable failing tests
Date: Mon, 27 Jan 2025 09:03:21 +0000
Message-ID: <377253.patch.3d3df26da571@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/3d3df26da57116f68a4cb0be79ec4945b74247eb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkginfo/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pkginfo/default.nix b/pkgs/development/python-modules/pkginfo/default.nix
index 734c57e69560..0048c0a12607 100644
--- a/pkgs/development/python-modules/pkginfo/default.nix
+++ b/pkgs/development/python-modules/pkginfo/default.nix
@@ -21,8 +21,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
-    # wheel metadata version mismatch 2.1 vs 2.3
+    # wheel metadata version mismatch 2.1 vs 2.2
+    "test_get_metadata_w_module"
+    "test_get_metadata_w_package_name"
     "test_installed_ctor_w_dist_info"
+    "test_installed_ctor_w_name"
+    "test_installed_ctor_w_package"
   ];
 
   pythonImportsCheck = [ "pkginfo" ];
