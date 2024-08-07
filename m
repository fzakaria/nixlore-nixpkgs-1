From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.aioswitcher: 3.4.3 -> 4.0.0
Date: Wed, 07 Aug 2024 10:02:55 +0000
Message-ID: <332965.patch.e139214a294e@nixpkgs.nixlore.dev>
In-Reply-To: <332965@nixpkgs.nixlore.dev>
References: <332965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332965/commits/e139214a294e4198b9d555b7b1e46fc21aef8e9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/4.0.0
---
 .../python-modules/aioswitcher/default.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index cfdde67b22dd..88a3dbec27cb 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -3,7 +3,9 @@
   assertpy,
   buildPythonPackage,
   fetchFromGitHub,
+  freezegun,
   poetry-core,
+  pycryptodome,
   pytest-asyncio,
   pytest-mockservers,
   pytest-resource-path,
@@ -11,26 +13,34 @@
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
+  requests,
   time-machine,
+  types-requests,
 }:
 
 buildPythonPackage rec {
   pname = "aioswitcher";
-  version = "3.4.3";
+  version = "4.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "TomerFi";
-    repo = pname;
+    repo = "aioswitcher";
     rev = "refs/tags/${version}";
-    hash = "sha256-yKHSExtnO9m8Tc3BmCqV8tJs59ynKOqUmekaOatGRTc=";
+    hash = "sha256-a6Sl36X+r6mVqRAcO0C2f4CT/FDPF7r3VHnQp3328qo=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pycryptodome
+    requests
+    types-requests
+  ];
 
   preCheck = ''
     export TZ=Asia/Jerusalem
@@ -38,6 +48,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     assertpy
+    freezegun
     pytest-asyncio
     pytest-mockservers
     pytest-resource-path
