From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: support blue_current component
Date: Tue, 06 Feb 2024 23:29:01 +0000
Message-ID: <286840.patch.b39d11c4a438@nixpkgs.nixlore.dev>
In-Reply-To: <286840@nixpkgs.nixlore.dev>
References: <286840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286840/commits/b39d11c4a438138893fe1999e74754dc2c734eb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluecurrent-api/default.nix | 2 ++
 pkgs/servers/home-assistant/component-packages.nix          | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bluecurrent-api/default.nix b/pkgs/development/python-modules/bluecurrent-api/default.nix
index d8b56e88a286..ca19887a0fb0 100644
--- a/pkgs/development/python-modules/bluecurrent-api/default.nix
+++ b/pkgs/development/python-modules/bluecurrent-api/default.nix
@@ -6,6 +6,7 @@
 , setuptools
 , pytz
 , websockets
+, pytest-asyncio
 , pytest-mock
 , pytestCheckHook
 }:
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bluecurrent_api" ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-mock
     pytestCheckHook
   ];
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 3375151ae042..8b8b626d5a01 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -419,7 +419,8 @@
     "bloomsky" = ps: with ps; [
     ];
     "blue_current" = ps: with ps; [
-    ]; # missing inputs: bluecurrent-api
+      bluecurrent-api
+    ];
     "bluemaestro" = ps: with ps; [
       aioesphomeapi
       aiohttp-cors
@@ -5784,6 +5785,7 @@
     "blackbird"
     "blebox"
     "blink"
+    "blue_current"
     "bluemaestro"
     "blueprint"
     "bluetooth"
