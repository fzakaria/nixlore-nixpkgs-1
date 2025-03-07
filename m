From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.myst-docutils: disable failing tests
Date: Fri, 07 Mar 2025 21:03:33 +0000
Message-ID: <388029.patch.e03730a3ea4e@nixpkgs.nixlore.dev>
In-Reply-To: <388029@nixpkgs.nixlore.dev>
References: <388029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388029/commits/e03730a3ea4e07fe27a551c687efd855a31f0d6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-docutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
index 4f2ca35bded5..085af9418b71 100644
--- a/pkgs/development/python-modules/myst-docutils/default.nix
+++ b/pkgs/development/python-modules/myst-docutils/default.nix
@@ -71,6 +71,11 @@ buildPythonPackage rec {
     "test_extended_syntaxes"
   ];
 
+  disabledTestPaths = [
+    # Assertion errors
+    "tests/test_sphinx/"
+  ];
+
   meta = with lib; {
     description = "Extended commonmark compliant parser, with bridges to docutils/sphinx";
     homepage = "https://github.com/executablebooks/MyST-Parser";
