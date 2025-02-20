From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.jieba: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:27 +0000
Message-ID: <383766.patch.5207d05960db@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/5207d05960db394e387e381cf47fded865fc2b42
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/development/python-modules/jieba/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/jieba/default.nix b/pkgs/development/python-modules/jieba/default.nix
index d6ea70b40011..efce378d706b 100644
--- a/pkgs/development/python-modules/jieba/default.nix
+++ b/pkgs/development/python-modules/jieba/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  glibcLocales,
   python,
   isPy3k,
 }:
@@ -20,15 +19,12 @@ buildPythonPackage rec {
     sha256 = "028vmd6sj6wn9l1ilw7qfmlpyiysnlzdgdlhwxs6j4fvq0gyrwxk";
   };
 
-  nativeCheckInputs = [ glibcLocales ];
-
   # UnicodeEncodeError
   doCheck = isPy3k;
 
   # Citing https://github.com/fxsjy/jieba/issues/384: "testcases is in a mess"
   # So just picking random ones that currently work
   checkPhase = ''
-    export LC_ALL=en_US.UTF-8
     ${python.interpreter} test/test.py
     ${python.interpreter} test/test_tokenize.py
   '';
