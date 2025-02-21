From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] python313Packages.aiosignal: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:21 +0000
Message-ID: <384002.patch.095379aee4c4@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/095379aee4c44463d2a1546ed5e654117c6a69c0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosignal/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosignal/default.nix b/pkgs/development/python-modules/aiosignal/default.nix
index cf74cfca0fb1..128e8c4f2d9b 100644
--- a/pkgs/development/python-modules/aiosignal/default.nix
+++ b/pkgs/development/python-modules/aiosignal/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   frozenlist,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -26,13 +27,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ];
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace "filterwarnings = error" "" \
-      --replace "--cov=aiosignal" ""
+      --replace "filterwarnings = error" ""
   '';
 
   pythonImportsCheck = [ "aiosignal" ];
