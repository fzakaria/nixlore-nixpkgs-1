From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ledgerblue: enable build on darwin
Date: Tue, 16 Jan 2024 14:34:01 +0000
Message-ID: <281335.patch.e75479d0a63c@nixpkgs.nixlore.dev>
In-Reply-To: <281335@nixpkgs.nixlore.dev>
References: <281335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281335/commits/e75479d0a63c28ea099c7aea51ff8bbbb3d68cbe
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledgerblue/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
index 5a39ef7ecba4..9342f8d3b5da 100644
--- a/pkgs/development/python-modules/ledgerblue/default.nix
+++ b/pkgs/development/python-modules/ledgerblue/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , bleak
 , buildPythonPackage
 , ecpy
@@ -29,7 +30,6 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    bleak
     ecpy
     future
     hidapi
@@ -41,6 +41,9 @@ buildPythonPackage rec {
     pyelftools
     python-u2flib-host
     websocket-client
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    bleak
   ];
 
   # No tests
