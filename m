From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python313Packages.litellm: 1.59.7 -> 1.59.7
Date: Mon, 27 Jan 2025 09:04:14 +0000
Message-ID: <377253.patch.f71b6416b32d@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/f71b6416b32d5ee7dfed9852d213f63858b05be0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BerriAI/litellm/releases/tag/v1.59.7
---
 pkgs/development/python-modules/litellm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 35148907d63c..83bd297b50af 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.59.0";
+  version = "1.59.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -46,11 +46,13 @@ buildPythonPackage rec {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-n2cOfMY9NnPtX2k7+B36fwp6fgphqmHQIqlpn1aPPyM=";
+    hash = "sha256-pz1dHvI01repDyyft/sjwhAYcDyFdv9DDYHgq546v1Q=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "httpx" ];
+
   dependencies = [
     aiohttp
     click
