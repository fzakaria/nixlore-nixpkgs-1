From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] python3Packages.cligj: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:22 +0000
Message-ID: <383766.patch.511673c81f5e@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/511673c81f5e643cdf1cd8ab6647b4925e692545
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cligj/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cligj/default.nix b/pkgs/development/python-modules/cligj/default.nix
index 9be9ce2f5aca..1d3c57b3edfc 100644
--- a/pkgs/development/python-modules/cligj/default.nix
+++ b/pkgs/development/python-modules/cligj/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   click,
   pytest,
-  glibcLocales,
 }:
 
 buildPythonPackage rec {
@@ -23,11 +22,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest
-    glibcLocales
   ];
 
   checkPhase = ''
-    LC_ALL=en_US.utf-8 pytest tests
+    pytest tests
   '';
 
   meta = with lib; {
