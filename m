From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] python313Packages.aiolimiter: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:18 +0000
Message-ID: <384002.patch.3d205ab256f2@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/3d205ab256f27e077c36940783ba9b75d182cac2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolimiter/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiolimiter/default.nix b/pkgs/development/python-modules/aiolimiter/default.nix
index 1603d1009da3..f6f5dfdc575b 100644
--- a/pkgs/development/python-modules/aiolimiter/default.nix
+++ b/pkgs/development/python-modules/aiolimiter/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   importlib-metadata,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   toml,
@@ -30,15 +31,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
     toml
   ];
 
-  postPatch = ''
-    substituteInPlace tox.ini \
-      --replace " --cov=aiolimiter --cov-config=tox.ini --cov-report term-missing" ""
-  '';
-
   pythonImportsCheck = [ "aiolimiter" ];
 
   meta = with lib; {
