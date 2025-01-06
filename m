From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aiosyncthing: migrate to pytest-cov-stub
Date: Mon, 06 Jan 2025 11:14:14 +0000
Message-ID: <371396.patch.b6f118ba5b1a@nixpkgs.nixlore.dev>
In-Reply-To: <371396@nixpkgs.nixlore.dev>
References: <371396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371396/commits/b6f118ba5b1a286b12ad1d82c9ac66fe6362ba93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosyncthing/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiosyncthing/default.nix b/pkgs/development/python-modules/aiosyncthing/default.nix
index 59bc50e78e37..7bb23bce17ec 100644
--- a/pkgs/development/python-modules/aiosyncthing/default.nix
+++ b/pkgs/development/python-modules/aiosyncthing/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   expects,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   yarl,
@@ -32,17 +33,13 @@ buildPythonPackage rec {
     aioresponses
     expects
     pytestCheckHook
+    pytest-cov-stub
     pytest-asyncio
     pytest-mock
   ];
 
   pytestFlagsArray = [ "--asyncio-mode=auto" ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace " --cov=aiosyncthing --cov-report=html" ""
-  '';
-
   pythonImportsCheck = [ "aiosyncthing" ];
 
   meta = with lib; {
