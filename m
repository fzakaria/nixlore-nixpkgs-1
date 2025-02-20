From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.pymediainfo: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:23 +0000
Message-ID: <383766.patch.7077d1e81f56@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/7077d1e81f569677a02bf101dd7f75ba42f0e316
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/development/python-modules/pymediainfo/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
index 016b5ee6bf24..7ebd4dbc5503 100644
--- a/pkgs/development/python-modules/pymediainfo/default.nix
+++ b/pkgs/development/python-modules/pymediainfo/default.nix
@@ -6,7 +6,6 @@
   libmediainfo,
   setuptools-scm,
   pytest,
-  glibcLocales,
   pythonOlder,
 }:
 
@@ -35,12 +34,10 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools-scm ];
 
   nativeCheckInputs = [
-    glibcLocales
     pytest
   ];
 
   checkPhase = ''
-    export LC_ALL=en_US.UTF-8
     py.test -k 'not test_parse_url' tests
   '';
 
