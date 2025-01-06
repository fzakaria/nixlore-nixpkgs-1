From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioasuswrt: migrate to pytest-cov-stub
Date: Mon, 06 Jan 2025 11:05:41 +0000
Message-ID: <371393.patch.4c8505b430d6@nixpkgs.nixlore.dev>
In-Reply-To: <371393@nixpkgs.nixlore.dev>
References: <371393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371393/commits/4c8505b430d65a78d50ed4c2089c0e3af94d4323
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioasuswrt/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
index d9e9492cbec2..ff54fa553086 100644
--- a/pkgs/development/python-modules/aioasuswrt/default.nix
+++ b/pkgs/development/python-modules/aioasuswrt/default.nix
@@ -3,6 +3,7 @@
   asyncssh,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-cov-stub,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -24,18 +25,13 @@ buildPythonPackage rec {
     hash = "sha256-RQxIgAU9KsTbcTKc/Zl+aP77lbDSeiYzR48MtIVwacc=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--cov-report html" "" \
-      --replace-fail "--cov-report term-missing" ""
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ asyncssh ];
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytest-mock
     pytestCheckHook
   ];
