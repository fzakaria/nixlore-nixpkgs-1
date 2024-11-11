From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nanobind: reenable checks on x86_64-darwin
Date: Mon, 11 Nov 2024 12:23:50 +0000
Message-ID: <355191.patch.30c9072b8d8d@nixpkgs.nixlore.dev>
In-Reply-To: <355191@nixpkgs.nixlore.dev>
References: <355191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355191/commits/30c9072b8d8d8fcd5cd61460dc086c5f150bbd10
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch reenables all checks except the ones depending on tensorflow
and jax for x64_64-darwin. They have been disabled because
tensorflow-bin is not available on x64_64-darwin (#327844). However,
this was overkill. The nanobind tests themselves check if tensorflow is
available or not and skip the respective test cases.
---
 .../python-modules/nanobind/default.nix       | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index f08378fdec68..63070760c9b4 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -53,17 +53,18 @@ buildPythonPackage rec {
     make -j $NIX_BUILD_CORES
   '';
 
-  # skip testing on platforms disabled for tensorflow-bin
-  doCheck = !(builtins.elem stdenv.hostPlatform.system tensorflow-bin.meta.badPlatforms);
-  nativeCheckInputs = [
-    pytestCheckHook
-    numpy
-    scipy
-    torch
-    tensorflow-bin
-    jax
-    jaxlib
-  ];
+  nativeCheckInputs =
+    [
+      pytestCheckHook
+      numpy
+      scipy
+      torch
+    ]
+    ++ lib.optionals (!(builtins.elem stdenv.hostPlatform.system tensorflow-bin.meta.badPlatforms)) [
+      tensorflow-bin
+      jax
+      jaxlib
+    ];
 
   meta = {
     homepage = "https://github.com/wjakob/nanobind";
