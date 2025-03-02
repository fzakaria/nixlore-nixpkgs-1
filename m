From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildPythonPackage: sort lib inheritance
Date: Sun, 02 Mar 2025 18:46:31 +0000
Message-ID: <386449.patch.f2cbc7da9e07@nixpkgs.nixlore.dev>
In-Reply-To: <386449@nixpkgs.nixlore.dev>
References: <386449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386449/commits/f2cbc7da9e0786d2c31fd6e8df2e771510c4b7ca
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index db8fcbb027e2..aefdd4aa11fb 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -33,19 +33,19 @@ let
   inherit (builtins) unsafeGetAttrPos;
   inherit (lib)
     elem
-    optionalString
-    max
-    stringLength
+    extendDerivation
     fixedWidthString
     getName
-    optional
-    optionals
-    optionalAttrs
     hasSuffix
-    extendDerivation
     head
-    splitString
     isBool
+    max
+    optional
+    optionalAttrs
+    optionals
+    optionalString
+    splitString
+    stringLength
     ;
 
   leftPadName =
