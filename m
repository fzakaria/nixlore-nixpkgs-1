From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.notion-client: disable http test to fix build
Date: Thu, 07 Nov 2024 20:26:54 +0000
Message-ID: <354315.patch.ba89dccdcda9@nixpkgs.nixlore.dev>
In-Reply-To: <354315@nixpkgs.nixlore.dev>
References: <354315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354315/commits/ba89dccdcda9842284e5b128ad01adc9f9dc1a1c
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notion-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/notion-client/default.nix b/pkgs/development/python-modules/notion-client/default.nix
index 6ec520c3ae47..ca931b8510d6 100644
--- a/pkgs/development/python-modules/notion-client/default.nix
+++ b/pkgs/development/python-modules/notion-client/default.nix
@@ -43,6 +43,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "notion_client" ];
 
+  disabledTests = [
+    "test_api_http_response_error"
+  ];
+
   meta = with lib; {
     description = "Python client for the official Notion API";
     homepage = "https://github.com/ramnes/notion-sdk-py";
