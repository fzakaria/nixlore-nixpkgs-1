From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flax: 0.10.5 -> 0.10.6
Date: Wed, 23 Apr 2025 20:29:39 +0000
Message-ID: <401226.patch.cce79a76b80b@nixpkgs.nixlore.dev>
In-Reply-To: <401226@nixpkgs.nixlore.dev>
References: <401226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401226/commits/cce79a76b80bc71bb1ed0719d309c66391d7cd45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/flax/compare/refs/tags/v0.10.5...refs/tags/v0.10.6

Changelog: https://github.com/google/flax/releases/tag/v0.10.6
---
 .../python-modules/flax/default.nix           | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 987a2bc479ab..50abb5eadef9 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -39,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "flax";
-  version = "0.10.5";
+  version = "0.10.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flax";
     tag = "v${version}";
-    hash = "sha256-8ZJbuPht9vQV52HN7eMqHBaNkzRP4K6K9CSw68vSTys=";
+    hash = "sha256-HhepJp7y2YN05XcZhB/L08g+yOfTJPRzd2m4ALQJGvw=";
   };
 
   build-system = [
@@ -97,16 +96,10 @@ buildPythonPackage rec {
     "examples/*"
   ];
 
-  disabledTests =
-    [
-      # AssertionError: [Chex] Function 'add' is traced > 1 times!
-      "PadShardUnpadTest"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
-      "test_ref_changed"
-      "test_structure_changed"
-    ];
+  disabledTests = [
+    # AssertionError: [Chex] Function 'add' is traced > 1 times!
+    "PadShardUnpadTest"
+  ];
 
   passthru = {
     updateScript = writeScript "update.sh" ''
