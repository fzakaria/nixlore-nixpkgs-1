From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/99] python313Packages.knocki: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:07 +0000
Message-ID: <413119.patch.fa2b1069a9ab@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/fa2b1069a9ab93a40adf980f833b00e698139a5d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/knocki/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/knocki/default.nix b/pkgs/development/python-modules/knocki/default.nix
index 82e4c4985ca1..44ddf26a0b19 100644
--- a/pkgs/development/python-modules/knocki/default.nix
+++ b/pkgs/development/python-modules/knocki/default.nix
@@ -10,6 +10,7 @@
   pythonOlder,
   pytestCheckHook,
   pytest-aiohttp,
+  pytest-cov-stub,
   syrupy,
   yarl,
 }:
@@ -28,11 +29,6 @@ buildPythonPackage rec {
     hash = "sha256-85w+fj00VW0miNt+xRMcU6szg/Z7QaeKLGw2BV7X0T4=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "addopts = \"--cov\"" ""
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -46,6 +42,7 @@ buildPythonPackage rec {
     aioresponses
     pytestCheckHook
     pytest-aiohttp
+    pytest-cov-stub
     syrupy
   ];
 
