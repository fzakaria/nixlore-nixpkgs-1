From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python312Packages.voluptuous-openapi: 0.0.4 -> 0.0.5
Date: Mon, 12 Aug 2024 21:35:17 +0000
Message-ID: <334241.patch.72713a60b78f@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/72713a60b78f497d8ee72c3c005ace81aa80585c
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/voluptuous-openapi/releases/tag/v0.0.5
---
 .../python-modules/voluptuous-openapi/default.nix    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/voluptuous-openapi/default.nix b/pkgs/development/python-modules/voluptuous-openapi/default.nix
index a1f75cb60b01..43a38fa5d3b6 100644
--- a/pkgs/development/python-modules/voluptuous-openapi/default.nix
+++ b/pkgs/development/python-modules/voluptuous-openapi/default.nix
@@ -15,15 +15,14 @@
 
 buildPythonPackage rec {
   pname = "voluptuous-openapi";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Shulyaka";
+    owner = "home-assistant-libs";
     repo = "voluptuous-openapi";
-    # TODO: https://github.com/Shulyaka/voluptuous-openapi/commit/155f2dd6d55998c41aaafe0aa8a980f78f9e478b#commitcomment-142845137
-    rev = "155f2dd6d55998c41aaafe0aa8a980f78f9e478b";
-    hash = "sha256-ciAaWTltPKT9NzfxWoX6gk1gSMszQjVVimfn/0D+mfg=";
+    rev = "v${version}";
+    hash = "sha256-QZi2uxFrYMSJVKIHTRBlGAM1sCD6oIzsZNQH7zkXL8w=";
   };
 
   build-system = [ setuptools ];
@@ -35,8 +34,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "voluptuous_openapi" ];
 
   meta = with lib; {
+    changelog = "https://github.com/home-assistant-libs/voluptuous-openapi/releases/tag/${src.rev}";
     description = "Convert voluptuous schemas to OpenAPI Schema object";
-    homepage = "https://github.com/Shulyaka/voluptuous-openapi";
+    homepage = "https://github.com/home-assistant-libs/voluptuous-openapi";
     license = licenses.asl20;
     maintainers = with maintainers; [ hexa ];
   };
