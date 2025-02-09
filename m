From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.weaviate-client: break on darwin
Date: Sun, 09 Feb 2025 03:36:33 +0000
Message-ID: <380528.patch.0e12f014f230@nixpkgs.nixlore.dev>
In-Reply-To: <380528@nixpkgs.nixlore.dev>
References: <380528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380528/commits/0e12f014f2301e1f73125ece966250f08ed86ff4
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weaviate-client/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 8cf07085e43e..b63027b8acfb 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -92,6 +92,8 @@ buildPythonPackage rec {
     "mock_tests"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "weaviate" ];
 
   meta = {
@@ -100,5 +102,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/weaviate/weaviate-python-client/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
+    badPlatforms = [
+      # weaviate.exceptions.WeaviateGRPCUnavailableError
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
