From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.jsonformatter: enable tests
Date: Fri, 22 Nov 2024 04:08:43 +0000
Message-ID: <358055.patch.b185471c21cd@nixpkgs.nixlore.dev>
In-Reply-To: <358055@nixpkgs.nixlore.dev>
References: <358055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358055/commits/b185471c21cdebc9b4167abc61138e9cd6fb1378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonformatter/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jsonformatter/default.nix b/pkgs/development/python-modules/jsonformatter/default.nix
index a8af9de60a87..9520d08100ca 100644
--- a/pkgs/development/python-modules/jsonformatter/default.nix
+++ b/pkgs/development/python-modules/jsonformatter/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -19,6 +20,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "jsonformatter" ];
 
   meta = with lib; {
