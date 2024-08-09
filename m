From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.exchangelib: 5.4.1 -> 5.4.2
Date: Fri, 09 Aug 2024 14:00:22 +0000
Message-ID: <333458.patch.449437d31b68@nixpkgs.nixlore.dev>
In-Reply-To: <333458@nixpkgs.nixlore.dev>
References: <333458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333458/commits/449437d31b684bcdaa6830fb2accac3cb0a116fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ecederstrand/exchangelib/compare/refs/tags/v5.4.1...v5.4.2

Changelog: https://github.com/ecederstrand/exchangelib/blob/v5.4.2/CHANGELOG.md
---
 pkgs/development/python-modules/exchangelib/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
index 1ee6dcfb3215..805c348756e1 100644
--- a/pkgs/development/python-modules/exchangelib/default.nix
+++ b/pkgs/development/python-modules/exchangelib/default.nix
@@ -29,18 +29,20 @@
 
 buildPythonPackage rec {
   pname = "exchangelib";
-  version = "5.4.1";
+  version = "5.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ecederstrand";
     repo = "exchangelib";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FPn2l+PkTXFqzjqF4kQ8KE49BXZUzDDIcFI3UqoxqQM=";
+    hash = "sha256-UAc8Aju2+AM7m8XbWliVNzfWlL5fdPDa2q6Fsw04nHQ=";
   };
 
+  pythonRelaxDeps = [ "defusedxml" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
