From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.x-wr-timezone: 1.0.1 -> 2.0.0
Date: Wed, 27 Nov 2024 18:46:27 +0000
Message-ID: <359646.patch.4aa9f8fb7682@nixpkgs.nixlore.dev>
In-Reply-To: <359646@nixpkgs.nixlore.dev>
References: <359646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359646/commits/4aa9f8fb76823c495caf79fd6c3afb4c61f00d17
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niccokunzmann/x-wr-timezone/compare/v1.0.1...v2.0.0

Changelog: https://github.com/niccokunzmann/x-wr-timezone/blob/v2.0.0/README.rst#changelog
---
 .../python-modules/x-wr-timezone/default.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index 507180439589..90a25e98ee74 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -3,29 +3,32 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  click,
   icalendar,
   tzdata,
   pytestCheckHook,
   restructuredtext-lint,
   pygments,
   pytz,
+  pytest-click,
 }:
 
 buildPythonPackage rec {
   pname = "x-wr-timezone";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niccokunzmann";
     repo = "x-wr-timezone";
-    rev = "v${version}";
-    hash = "sha256-MDFniFhgRuNtYITH/IUUP/HHC79coqxgXrlErj+Yrcs=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-F/bNETgscbhEkpG/D1eSJaBNdpi0+xEYuNL4RURGST0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    click
     icalendar
     tzdata
   ];
@@ -35,6 +38,7 @@ buildPythonPackage rec {
     restructuredtext-lint
     pygments
     pytz
+    pytest-click
   ];
 
   preCheck = ''
