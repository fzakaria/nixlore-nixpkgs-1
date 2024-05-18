From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.heudiconv: refactor
Date: Sat, 18 May 2024 17:52:24 +0000
Message-ID: <312707.patch.85046d1188d9@nixpkgs.nixlore.dev>
In-Reply-To: <312707@nixpkgs.nixlore.dev>
References: <312707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312707/commits/85046d1188d994e83a0b99a0a832cf15eaf06be9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heudiconv/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
index c80ff30b5217..f20f95f1041b 100644
--- a/pkgs/development/python-modules/heudiconv/default.nix
+++ b/pkgs/development/python-modules/heudiconv/default.nix
@@ -62,6 +62,11 @@ buildPythonPackage rec {
     "heudiconv"
   ];
 
+  disabledTests = [
+    # No such file or directory
+    "test_bvals_are_zero"
+  ];
+
   meta = with lib; {
     description = "Flexible DICOM converter for organizing imaging data";
     homepage = "https://heudiconv.readthedocs.io";
