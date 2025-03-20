From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.betterproto: switch to existing pytest-asyncio downgrade
Date: Thu, 20 Mar 2025 23:59:12 +0000
Message-ID: <391698.patch.7d9df99795ef@nixpkgs.nixlore.dev>
In-Reply-To: <391698@nixpkgs.nixlore.dev>
References: <391698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391698/commits/7d9df99795ef8481071d42c08b8675cd622af96d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: =?UTF-8?q?Robert=20Sch=C3=BCtz?= <nix@dotlambda.de>
---
 .../python-modules/betterproto/default.nix    | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index e77dffda264b..5dc412400f05 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -12,28 +12,13 @@
   python,
   pydantic,
   pytest7CheckHook,
-  pytest-asyncio,
+  pytest-asyncio_0_21,
   pytest-mock,
   typing-extensions,
   tomlkit,
   grpcio-tools,
 }:
 
-let
-  # using a older version of pytest-asyncio only for tests
-  # https://github.com/pytest-dev/pytest-asyncio/issues/928
-  pytest-asyncio_23_8 = (
-    pytest-asyncio.overridePythonAttrs (old: rec {
-      version = "0.23.8";
-      src = fetchFromGitHub {
-        inherit (old.src) owner repo;
-        tag = "v${version}";
-        hash = "sha256-kMv0crYuYHi1LF+VlXizZkG87kSL7xzsKq9tP9LgFVY=";
-      };
-    })
-  );
-in
-
 buildPythonPackage rec {
   pname = "betterproto";
   version = "2.0.0b6";
@@ -70,7 +55,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     grpcio-tools
     pydantic
-    pytest-asyncio_23_8
+    pytest-asyncio_0_21
     pytest-mock
     pytest7CheckHook
     tomlkit
