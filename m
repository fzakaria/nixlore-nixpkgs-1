From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] crocoddyl: deactivate failing tests on darwin for now
Date: Wed, 12 Feb 2025 14:46:55 +0000
Message-ID: <381478.patch.32ef3b938902@nixpkgs.nixlore.dev>
In-Reply-To: <381478@nixpkgs.nixlore.dev>
References: <381478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381478/commits/32ef3b938902e189487e864f1ce9464affd57fb1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index 9b91fd7cb5d7..773898277627 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -59,11 +59,17 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.scipy
     ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
-    (lib.cmakeBool "BUILD_EXAMPLES" pythonSupport)
-    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
+      (lib.cmakeBool "BUILD_EXAMPLES" pythonSupport)
+      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # ref. https://github.com/stack-of-tasks/pinocchio/issues/2563
+      # remove this for crocoddyl >= 3.0.0
+      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;test_pybinds_*")
+    ];
 
   prePatch = ''
     substituteInPlace \
