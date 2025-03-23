From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ldap3-bleeding-edge: add optional-dependencies
Date: Sun, 23 Mar 2025 10:15:32 +0000
Message-ID: <392325.patch.014a956f1b8b@nixpkgs.nixlore.dev>
In-Reply-To: <392325@nixpkgs.nixlore.dev>
References: <392325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392325/commits/014a956f1b8ba613e2359c9da65b77b304f67d10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ldap3-bleeding-edge/default.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
index 82abd2041a05..82c343070f31 100644
--- a/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
+++ b/pkgs/development/python-modules/ldap3-bleeding-edge/default.nix
@@ -24,11 +24,14 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
-    gssapi
     pyasn1
     pycryptodomex
   ];
 
+  optional-dependencies = {
+    kerberos = [ gssapi ];
+  };
+
   pythonImportsCheck = [ "ldap3" ];
 
   # Tests require network access
