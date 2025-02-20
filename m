From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python3Packages.pathlib2: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:20 +0000
Message-ID: <383766.patch.597b3c6f545a@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/597b3c6f545ab03f1f6a59d3fd2cd00aebf1dcea
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/development/python-modules/pathlib2/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index c439b1b04cf9..5e5663c054af 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -5,7 +5,6 @@
   six,
   pythonOlder,
   scandir ? null,
-  glibcLocales,
   typing,
 }:
 
@@ -25,11 +24,6 @@ buildPythonPackage rec {
       scandir
       typing
     ];
-  nativeCheckInputs = [ glibcLocales ];
-
-  preCheck = ''
-    export LC_ALL="en_US.UTF-8"
-  '';
 
   meta = with lib; {
     description = "This module offers classes representing filesystem paths with semantics appropriate for different operating systems";
