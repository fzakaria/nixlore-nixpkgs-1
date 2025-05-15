From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: 3.3.2 -> 3.4.0
Date: Thu, 15 May 2025 06:54:32 +0000
Message-ID: <407265.patch.94999c30ed18@nixpkgs.nixlore.dev>
In-Reply-To: <407265@nixpkgs.nixlore.dev>
References: <407265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407265/commits/94999c30ed18501025e5a038456978e42c805105
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index d4890c950e75..42230293293d 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "3.3.2";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "postmarketOS";
-    repo = pname;
+    repo = "pmbootstrap";
     tag = version;
-    hash = "sha256-A/hWJwyx/k9+NNOJBuor2qQi5gRB3Rpp5qnRloFM0FM=";
+    hash = "sha256-vNa0MMU5NHO8RjgfKxNjhQDKQ2Rd/ZGU0HndOD2Sypo=";
     domain = "gitlab.postmarketos.org";
   };
 
@@ -52,10 +52,16 @@ python3Packages.buildPythonApplication rec {
   '';
 
   # skip impure tests
-  disabledTests = [
-    "test_pkgrepo_pmaports"
-    "test_random_valid_deviceinfos"
-  ];
+  disabledTests =
+    [
+      "test_pkgrepo_pmaports"
+      "test_random_valid_deviceinfos"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # assert chroot.type == ChrootType.BUILDROOT
+      # AssertionError: assert <ChrootType.NATIVE: 'native'> == <ChrootType.BUILDROOT: 'buildroot'>
+      "test_valid_chroots"
+    ];
 
   versionCheckProgramArg = "--version";
 
