From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python311Packages.avwx-engine: migrate to pytest-cov-stub
Date: Tue, 06 Aug 2024 22:06:33 +0000
Message-ID: <332843.patch.526d7537bb8f@nixpkgs.nixlore.dev>
In-Reply-To: <332843@nixpkgs.nixlore.dev>
References: <332843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332843/commits/526d7537bb8f72b14b485776a1cfe238c0886460
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avwx-engine/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/avwx-engine/default.nix b/pkgs/development/python-modules/avwx-engine/default.nix
index 0d0be882efe8..af6162dc9263 100644
--- a/pkgs/development/python-modules/avwx-engine/default.nix
+++ b/pkgs/development/python-modules/avwx-engine/default.nix
@@ -7,6 +7,7 @@
   httpx,
   numpy,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
@@ -31,10 +32,6 @@ buildPythonPackage rec {
     hash = "sha256-CUnUz2SsXtWaqGzaB1PH+EoHqebSue6e8GXhRZRcXLs=";
   };
 
-  postPatch = ''
-    sed -i -e "/--cov/d" -e "/--no-cov/d" pyproject.toml
-  '';
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -61,6 +58,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
     time-machine
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
