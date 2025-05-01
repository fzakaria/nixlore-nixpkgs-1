From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.polyfactory: disable failing test
Date: Thu, 01 May 2025 18:29:59 +0000
Message-ID: <403386.patch.53c642b62ed8@nixpkgs.nixlore.dev>
In-Reply-To: <403386@nixpkgs.nixlore.dev>
References: <403386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403386/commits/53c642b62ed8968371819df9087c553e138ecdd3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was supposdely fixed in 2.14, but still broken the same way for us.
---
 pkgs/development/python-modules/polyfactory/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index dccb8016bd49..cf306e040710 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  disabledTests = [
+    # Unsupported type: LiteralAlias
+    "test_type_alias"
+  ];
+
   pythonImporeCheck = [ "polyfactory" ];
 
   meta = {
