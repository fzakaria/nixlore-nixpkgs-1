From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.inotify: drop nose dependency
Date: Mon, 29 Jul 2024 04:56:12 +0000
Message-ID: <330776.patch.56418396999f@nixpkgs.nixlore.dev>
In-Reply-To: <330776@nixpkgs.nixlore.dev>
References: <330776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330776/commits/56418396999f28b16be45da7a069ff424c31ca4b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inotify/default.nix        | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
index 6e8e7f0aba67..874bdd4550f3 100644
--- a/pkgs/development/python-modules/inotify/default.nix
+++ b/pkgs/development/python-modules/inotify/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -18,10 +18,21 @@ buildPythonPackage rec {
     fetchSubmodules = false;
   };
 
-  nativeCheckInputs = [ nose ];
+  postPatch = ''
+    # Needed because assertEquals was removed in python 3.12
+    substituteInPlace tests/test_inotify.py \
+      --replace-fail "assertEquals" "assertEqual" \
+  '';
 
-  # dunno what's wrong but the module works regardless
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Disable these tests as they're flaky.
+  # The returned list can be in a different order, which causes the tests to fail.
+  disabledTests = [
+    "test__automatic_new_watches_on_new_paths"
+    "test__cycle"
+    "test__renames"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/dsoprea/PyInotify";
