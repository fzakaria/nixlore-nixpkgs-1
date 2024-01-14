From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fonttools: add some key reverse-dependencies to passthru.tests
Date: Sun, 14 Jan 2024 12:57:19 +0000
Message-ID: <280929.patch.3e521e18c7e0@nixpkgs.nixlore.dev>
In-Reply-To: <280929@nixpkgs.nixlore.dev>
References: <280929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280929/commits/3e521e18c7e06ce140bc101826eeb32e99c79f58
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fonttools/default.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index db66e46f3d9d..1bccb594f23d 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -20,6 +20,11 @@
 , skia-pathops
 , uharfbuzz
 , pytestCheckHook
+
+# for passthru.tests
+, afdko
+, fpdf2
+, weasyprint
 }:
 
 buildPythonPackage rec {
@@ -91,6 +96,15 @@ buildPythonPackage rec {
     "Tests/ufoLib"
   ];
 
+  passthru.tests = {
+    inherit
+      afdko
+      fpdf2
+      matplotlib
+      weasyprint
+    ;
+  };
+
   meta = with lib; {
     homepage = "https://github.com/fonttools/fonttools";
     description = "A library to manipulate font files from Python";
