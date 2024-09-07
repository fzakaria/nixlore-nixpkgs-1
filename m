From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python312Packages.oauthlib: disable failing test with pyjwt 2.9.0
Date: Sat, 07 Sep 2024 11:50:15 +0000
Message-ID: <340294.patch.73c1748c1e08@nixpkgs.nixlore.dev>
In-Reply-To: <340294@nixpkgs.nixlore.dev>
References: <340294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340294/commits/73c1748c1e0827c996ae7c71034d3eb105a122a3
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oauthlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index e8211953bb44..84fc4a2627b8 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -47,6 +47,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
 
+  disabledTests = [
+    # https://github.com/oauthlib/oauthlib/issues/877
+    "test_rsa_bad_keys"
+  ];
+
   pythonImportsCheck = [ "oauthlib" ];
 
   passthru.tests = {
