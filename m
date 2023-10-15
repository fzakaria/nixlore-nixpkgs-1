From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.py-partiql-parser: disable on unsupported Python releases
Date: Sun, 15 Oct 2023 06:27:20 +0000
Message-ID: <261162.patch.1a8298fbdac8@nixpkgs.nixlore.dev>
In-Reply-To: <261162@nixpkgs.nixlore.dev>
References: <261162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261162/commits/1a8298fbdac856730a23026ecb0aa3aac3e18753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/py-partiql-parser/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-partiql-parser/default.nix b/pkgs/development/python-modules/py-partiql-parser/default.nix
index 42ad0c8dbf6c..6a64a439b0ac 100644
--- a/pkgs/development/python-modules/py-partiql-parser/default.nix
+++ b/pkgs/development/python-modules/py-partiql-parser/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , nix-update-script
 , pytestCheckHook
+, pythonOlder
 , setuptools
 , sure
 }:
@@ -10,7 +11,9 @@
 buildPythonPackage rec {
   pname = "py-partiql-parser";
   version = "0.3.8";
-  format = "pyproject";
+  pyproject = true;
+
+  disable = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "getmoto";
