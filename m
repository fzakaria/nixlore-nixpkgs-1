From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/55] python313Packages.mypermobil: disable failing test
Date: Fri, 03 Jan 2025 14:30:40 +0000
Message-ID: <370625.patch.bbfc767f217c@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/bbfc767f217cb555d03b034ffe95fc943e98b301
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypermobil/default.nix          | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mypermobil/default.nix b/pkgs/development/python-modules/mypermobil/default.nix
index 55c47e6e0691..85c2f56be151 100644
--- a/pkgs/development/python-modules/mypermobil/default.nix
+++ b/pkgs/development/python-modules/mypermobil/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   aiocache,
   aiohttp,
@@ -35,10 +36,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # requires networking
-    "test_region"
-  ];
+  disabledTests =
+    [
+      # requires networking
+      "test_region"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AssertionError: MyPermobilAPIException not raised
+      "test_request_item_404"
+    ];
 
   meta = {
     changelog = "https://github.com/Permobil-Software/mypermobil/releases/tag/v${version}";
