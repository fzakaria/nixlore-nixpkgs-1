From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.tuf: 3.1.1 -> 5.0.0
Date: Tue, 16 Apr 2024 20:16:42 +0000
Message-ID: <304626.patch.06065ac875cd@nixpkgs.nixlore.dev>
In-Reply-To: <304626@nixpkgs.nixlore.dev>
References: <304626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304626/commits/06065ac875cd1c5e6058828908040bf73fc135d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/theupdateframework/python-tuf/compare/refs/tags/v3.1.1...v5.0.0

Changelog: https://github.com/theupdateframework/python-tuf/blob/v5.0.0/docs/CHANGELOG.md
---
 pkgs/development/python-modules/tuf/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index 984bd6f54c4b..6f2c78201dac 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "tuf";
-  version = "3.1.1";
+  version = "5.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,17 +21,12 @@ buildPythonPackage rec {
     owner = "theupdateframework";
     repo = "python-tuf";
     rev = "refs/tags/v${version}";
-    hash = "sha256-HiF/b6aOhDhhQqYx/bjMXHABxmAJY4vkLlTheiL8zEo=";
+    hash = "sha256-dzFnPfZ5uT+o7efDTpDpXZI+jWg/pvXCReuLQH/oOxQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==" "hatchling>="
-  '';
-
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     securesystemslib
   ] ++ securesystemslib.optional-dependencies.pynacl ++ securesystemslib.optional-dependencies.crypto;
