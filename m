From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] python313Packages.async-modbus: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:26 +0000
Message-ID: <384002.patch.a9cda7f5e5b5@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/a9cda7f5e5b5d3ad54f9da2aa98ed9ce8052a971
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-modbus/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/async-modbus/default.nix b/pkgs/development/python-modules/async-modbus/default.nix
index 7e2cf669e603..83efbef9a9cb 100644
--- a/pkgs/development/python-modules/async-modbus/default.nix
+++ b/pkgs/development/python-modules/async-modbus/default.nix
@@ -4,7 +4,7 @@
   connio,
   fetchFromGitHub,
   fetchpatch,
-  pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -35,8 +35,6 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace '"--cov=async_modbus",' "" \
-      --replace '"--cov-report=html", "--cov-report=term",' "" \
       --replace '"--durations=2", "--verbose"' ""
   '';
 
@@ -48,7 +46,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ];
 
