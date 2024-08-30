From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] python312Packages.scipy.passthru.tests: test against numpy_1
Date: Fri, 30 Aug 2024 06:40:54 +0000
Message-ID: <338334.patch.361f6f18daf3@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/361f6f18daf35ef2726a62da3defc51f2ef016d2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 6f5a2e8a5d40..73b39cbfcbd7 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -39,6 +39,9 @@
 
   # Reverse dependency
   sage,
+  # Tests (temporary)
+  scipy,
+  numpy_1,
 }:
 
 let
@@ -221,6 +224,9 @@ buildPythonPackage {
       ++ (builtins.attrNames datasetsHashes);
     tests = {
       inherit sage;
+      withNumpy_1 = scipy.override {
+        numpy = numpy_1;
+      };
     };
   };
 
