From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python312Packages.chex: temporarily disable tests on python 3.13
Date: Sun, 08 Dec 2024 17:48:38 +0000
Message-ID: <363303.patch.51272ebe943e@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/51272ebe943e66bf3df74a8310738abee39b6f55
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chex/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index d9a4604ff255..d312d1114e28 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -18,6 +18,7 @@
   cloudpickle,
   dm-tree,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -51,6 +52,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # AttributeError: module 'unittest' has no attribute 'makeSuite'
+  # https://github.com/google-deepmind/chex/issues/371
+  # TODO: re-enable at next release
+  doCheck = pythonOlder "3.13";
+
   meta = {
     description = "Library of utilities for helping to write reliable JAX code";
     homepage = "https://github.com/deepmind/chex";
