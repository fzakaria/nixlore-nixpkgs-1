From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python312Packages.betterproto: disable flaky test
Date: Wed, 17 Apr 2024 09:31:52 +0000
Message-ID: <304756.patch.ed71d169badc@nixpkgs.nixlore.dev>
In-Reply-To: <304756@nixpkgs.nixlore.dev>
References: <304756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304756/commits/ed71d169badcb759a041f7016512f9a4d263fd2d
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betterproto/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index a35b24999230..28e810b74292 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -71,7 +71,11 @@ buildPythonPackage rec {
     "tests/inputs/oneof/test_oneof.py"
   ];
 
-  disabledTests = [ "test_pydantic_no_value" ];
+  disabledTests = [
+    "test_pydantic_no_value"
+    # Test is flaky
+    "test_binary_compatibility"
+  ];
 
   meta = with lib; {
     description = "Code generator & library for Protobuf 3 and async gRPC";
