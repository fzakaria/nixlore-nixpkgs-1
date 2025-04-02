From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keras: 3.9.1 -> 3.9.2
Date: Wed, 02 Apr 2025 21:30:09 +0000
Message-ID: <395604.patch.8117ed7d0baf@nixpkgs.nixlore.dev>
In-Reply-To: <395604@nixpkgs.nixlore.dev>
References: <395604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395604/commits/8117ed7d0baf9e0bb246cac6aac6fd13b5fb4168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/refs/tags/v3.9.1...v3.9.2

Changelog: https://github.com/keras-team/keras/releases/tag/v3.9.2
---
 pkgs/development/python-modules/keras/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 9108d76138a5..dbd00f718c0b 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.9.1";
+  version = "3.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     tag = "v${version}";
-    hash = "sha256-e4jHa+/HAe+bKUngcdF6zpI6+l7NvnjCEtNCAA5QHCo=";
+    hash = "sha256-mxQHqApyxO57zo/lK8p9xWEdEgkXF89yX/+pPBUlbwE=";
   };
 
   build-system = [
@@ -81,6 +81,10 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # NameError: name 'MockRemat' is not defined
+    # https://github.com/keras-team/keras/issues/21126
+    "test_functional_model_with_remat"
+
     # Tries to install the package in the sandbox
     "test_keras_imports"
 
