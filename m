From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/99] python313Packages.pilkit: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:25 +0000
Message-ID: <413119.patch.41044b803537@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/41044b803537f1c79adba025fba9ba77cac4b851
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pilkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pilkit/default.nix b/pkgs/development/python-modules/pilkit/default.nix
index a69b688ad538..b7a2f6130586 100644
--- a/pkgs/development/python-modules/pilkit/default.nix
+++ b/pkgs/development/python-modules/pilkit/default.nix
@@ -5,6 +5,7 @@
   mock,
   pillow,
   pytestCheckHook,
+  pytest-cov-stub,
   pythonOlder,
   setuptools,
 }:
@@ -30,11 +31,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     pytestCheckHook
+    pytest-cov-stub
   ];
 
   postPatch = ''
-    substituteInPlace tox.ini \
-      --replace " --cov --cov-report term-missing:skip-covered" ""
     substituteInPlace pilkit/processors/resize.py \
       --replace "Image.ANTIALIAS" "Image.Resampling.LANCZOS"
   '';
