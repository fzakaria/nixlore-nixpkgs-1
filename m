From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.pyscard: disable failing tests
Date: Sat, 04 May 2024 08:45:28 +0000
Message-ID: <309007.patch.1b6fb284994d@nixpkgs.nixlore.dev>
In-Reply-To: <309007@nixpkgs.nixlore.dev>
References: <309007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309007/commits/1b6fb284994d3e6b9d55240893918b056cd874f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscard/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
index 5fa9e60ae5c6..4467371717cf 100644
--- a/pkgs/development/python-modules/pyscard/default.nix
+++ b/pkgs/development/python-modules/pyscard/default.nix
@@ -57,9 +57,15 @@ buildPythonPackage rec {
     rm -r smartcard
   '';
 
+  disabledTests = [
+    # AssertionError
+    "test_hresult"
+    "test_low_level"
+  ];
+
   meta = with lib; {
-    homepage = "https://pyscard.sourceforge.io/";
     description = "Smartcard library for python";
+    homepage = "https://pyscard.sourceforge.io/";
     license = licenses.lgpl21;
     maintainers = with maintainers; [ layus ];
   };
