From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/99] python313Packages.freenub: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:55 +0000
Message-ID: <413119.patch.36f946cc8d7a@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/36f946cc8d7a2a2d816b70b8b7a5ea93f1a3aa57
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/freenub/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/freenub/default.nix b/pkgs/development/python-modules/freenub/default.nix
index 6c3702f6bbf2..c06a6c80830e 100644
--- a/pkgs/development/python-modules/freenub/default.nix
+++ b/pkgs/development/python-modules/freenub/default.nix
@@ -8,6 +8,7 @@
   pycryptodomex,
   busypie,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-vcr,
   pytestCheckHook,
   requests,
@@ -28,10 +29,6 @@ buildPythonPackage rec {
     hash = "sha256-UkW/7KUQ4uCu3cxDSL+kw0gjKjs4KnmxRIOLVP4hwyA=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -44,6 +41,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     busypie
     pytest-asyncio
+    pytest-cov-stub
     pytest-vcr
     pytestCheckHook
   ];
