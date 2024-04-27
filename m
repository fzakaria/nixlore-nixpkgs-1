From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/66] python311Packages.pymongo: add patch for CVE-2024-21506
Date: Sat, 27 Apr 2024 08:53:18 +0000
Message-ID: <307168.patch.7714adc58f9f@nixpkgs.nixlore.dev>
In-Reply-To: <307168@nixpkgs.nixlore.dev>
References: <307168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307168/commits/7714adc58f9fb4645034ff14a08533902ba88536
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymongo/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index bb6196f775a2..3159954241e4 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , pythonOlder
 , dnspython
 }:
@@ -17,6 +18,14 @@ buildPythonPackage rec {
     hash = "sha256-aB8lLkOz7wVMqRYWNfgbcw9NjK3Siz8rIAT1py+FOYI=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-21506.patch";
+      url = "https://github.com/mongodb/mongo-python-driver/commit/372b5d68d5a57ccc43b33407cd23f0bc79d99283.patch";
+      hash = "sha256-fv7zKSAap7WlRYvD+FSz83XFJwswID1ntYRoHO1g2Lg=";
+    })
+  ];
+
   propagatedBuildInputs = [
     dnspython
   ];
