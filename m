From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.drms: fix build
Date: Sun, 10 Nov 2024 13:15:59 +0000
Message-ID: <354984.patch.bde4a877452c@nixpkgs.nixlore.dev>
In-Reply-To: <354984@nixpkgs.nixlore.dev>
References: <354984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354984/commits/bde4a877452c7a3c59f44a7b4d446ea70c2a0422
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drms/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/drms/default.nix b/pkgs/development/python-modules/drms/default.nix
index df31801623c3..f079e61d6579 100644
--- a/pkgs/development/python-modules/drms/default.nix
+++ b/pkgs/development/python-modules/drms/default.nix
@@ -44,7 +44,10 @@ buildPythonPackage rec {
     pytest-doctestplus
   ];
 
-  disabledTests = [ "test_query_hexadecimal_strings" ];
+  disabledTests = [
+    "test_query_hexadecimal_strings"
+    "test_jsocinfoconstants" # Need network
+  ];
 
   disabledTestPaths = [ "docs/tutorial.rst" ];
 
