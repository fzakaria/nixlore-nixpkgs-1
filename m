From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python312Packages.sure: propagate mock
Date: Wed, 07 Aug 2024 06:25:36 +0000
Message-ID: <332914.patch.2ebc3e291299@nixpkgs.nixlore.dev>
In-Reply-To: <332914@nixpkgs.nixlore.dev>
References: <332914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332914/commits/2ebc3e29129965f272dd5cad789783646bbc0b2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used but undeclared runtime dependency.
---
 pkgs/development/python-modules/sure/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sure/default.nix b/pkgs/development/python-modules/sure/default.nix
index 45d3c055634f..f4ca02501d00 100644
--- a/pkgs/development/python-modules/sure/default.nix
+++ b/pkgs/development/python-modules/sure/default.nix
@@ -28,7 +28,11 @@ buildPythonPackage rec {
   '';
 
   build-system = [ setuptools ];
-  dependencies = [ six ];
+
+  dependencies = [
+    mock
+    six
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
