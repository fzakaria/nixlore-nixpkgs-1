From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pywerview: 0.7.2 -> 0.7.3
Date: Sun, 23 Mar 2025 10:15:33 +0000
Message-ID: <392325.patch.a7359ec4a3b6@nixpkgs.nixlore.dev>
In-Reply-To: <392325@nixpkgs.nixlore.dev>
References: <392325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392325/commits/a7359ec4a3b6fee07cdca66b81eaf1e2f161020d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: the-useless-one/pywerview@refs/tags/v0.7.2...v0.7.3

Changelog: https://github.com/the-useless-one/pywerview/releases/tag/v0.7.3
---
 pkgs/development/python-modules/pywerview/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pywerview/default.nix b/pkgs/development/python-modules/pywerview/default.nix
index b3f28bfa5af7..bf136eec51c1 100644
--- a/pkgs/development/python-modules/pywerview/default.nix
+++ b/pkgs/development/python-modules/pywerview/default.nix
@@ -3,7 +3,6 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
-  gssapi,
   impacket,
   ldap3-bleeding-edge,
   lxml,
@@ -15,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pywerview";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,14 +23,13 @@ buildPythonPackage rec {
     owner = "the-useless-one";
     repo = "pywerview";
     tag = "v${version}";
-    hash = "sha256-1JDohgEowOlbLsqzX5aAmMSfS6LffXwz1t3361IYq60=";
+    hash = "sha256-ZIv0IW7oruMBwinXvH/n1YEtbBFyLb8h/Qlh4JxvV4k=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     beautifulsoup4
-    gssapi
     impacket
     ldap3-bleeding-edge
     lxml
@@ -39,6 +37,10 @@ buildPythonPackage rec {
     pyasn1
   ];
 
+  optional-dependencies = {
+    kerberos = [ ldap3-bleeding-edge ] ++ ldap3-bleeding-edge.optional-dependencies.kerberos;
+  };
+
   # Module has no tests
   doCheck = false;
 
