From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3.pkgs.unicodeit: define CLI entrypoint
Date: Thu, 12 Sep 2024 12:23:21 +0000
Message-ID: <341370.patch.bdd81e2bbca7@nixpkgs.nixlore.dev>
In-Reply-To: <341370@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370/commits/bdd81e2bbca75e64f02c7e16e508e98f958e434f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicodeit/default.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
index 9e543ac8a675..09cc3f871875 100644
--- a/pkgs/development/python-modules/unicodeit/default.nix
+++ b/pkgs/development/python-modules/unicodeit/default.nix
@@ -2,9 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pytestCheckHook,
+  runCommand,
 
   setuptools,
+  unicodeit,
 }:
 buildPythonPackage rec {
   pname = "unicodeit";
@@ -18,6 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-NeR3fGDbOzwyq85Sep9KuUiARCvefN6l5xcb8D/ntHE=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Defines a CLI entry point, so `setuptools` generates an `unicodeit` executable
+      url = "https://github.com/svenkreiss/unicodeit/pull/79.patch";
+      hash = "sha256-mAhmU17K0adEFFAIf7ZeJ/cNohrzrL+sol7gYfWbPGo=";
+    })
+  ];
+
   build-system = [ setuptools ];
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -26,8 +37,20 @@ buildPythonPackage rec {
     "unicodeit.cli"
   ];
 
+  passthru.tests.entrypoint =
+    runCommand "python3-unicodeit-test-entrypoint"
+      {
+        nativeBuildInputs = [ unicodeit ];
+        preferLocalBuild = true;
+      }
+      ''
+        [[ "$(unicodeit "\BbbR")" = "ℝ" ]]
+        touch $out
+      '';
+
   meta = {
     description = "Converts LaTeX tags to unicode";
+    mainProgram = "unicodeit";
     homepage = "https://github.com/svenkreiss/unicodeit";
     licenses = with lib.licenses; [
       lppl13c
