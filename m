From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.whirlpool-sixth-sense: re-enable tests
Date: Sat, 04 Jan 2025 22:52:46 +0000
Message-ID: <370998.patch.e7e5edeefa93@nixpkgs.nixlore.dev>
In-Reply-To: <370998@nixpkgs.nixlore.dev>
References: <370998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370998/commits/e7e5edeefa9376da0881e72e5c4ab83343590c10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whirlpool-sixth-sense/default.nix         | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
index 5c5c0917f100..a9dbccf3140c 100644
--- a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
+++ b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
@@ -2,6 +2,7 @@
   lib,
   aioconsole,
   aiohttp,
+  aioresponses,
   async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
@@ -37,14 +38,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aioresponses
     pytest-asyncio
     pytest-mock
     pytestCheckHook
   ];
 
-  # https://github.com/abmantis/whirlpool-sixth-sense/issues/15
-  doCheck = false;
-
   pythonImportsCheck = [ "whirlpool" ];
 
   meta = with lib; {
