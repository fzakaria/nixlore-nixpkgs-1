From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gz-cmake: propagate dependencies for testing and building documentation
Date: Fri, 25 Apr 2025 14:14:32 +0000
Message-ID: <401775.patch.5ae23c6c62f6@nixpkgs.nixlore.dev>
In-Reply-To: <401775@nixpkgs.nixlore.dev>
References: <401775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401775/commits/5ae23c6c62f63aa19b2dcafb44aedbca9e2636b2
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-cmake/package.nix | 50 +++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index 215ebb8d98bc..674749a2fb30 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -3,10 +3,38 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
+
+  withDocs ? false,
   doxygen,
   graphviz,
-  pkg-config,
+
+  withTests ? false,
+  cppcheck,
+  gtest,
+  python3,
 }:
+let
+  # gz-cmake's functionalities make use of various programs.
+  # Depending on which functionalities are used, it might not be necessary to add them all.
+  #
+  # This is declared as a reusable function so that this
+  # package's tests and dependees can access them independently.
+  depConf =
+    {
+      doc,
+      test,
+    }:
+    lib.optionals doc [
+      doxygen
+      graphviz
+    ]
+    ++ lib.optionals test [
+      cppcheck
+      gtest
+      python3
+    ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-cmake";
   version = "4.1.1";
@@ -25,6 +53,26 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILDSYSTEM_TESTING" finalAttrs.doCheck)
+  ];
+
+  # Propagate dependencies to other packages as requested
+  propagatedNativeBuildInputs = depConf {
+    doc = withDocs;
+    test = withTests;
+  };
+
+  # Run the tests with all programs available
+  checkInputs = depConf {
+    doc = true;
+    test = true;
+  };
+
+  # 43 / 44 tests pass
+  # 44 - core_child_requires_core_nodep (Failed)
+  doCheck = false;
+
   meta = {
     description = "CMake modules to build Gazebo projects";
     homepage = "https://github.com/gazebosim/gz-cmake";
