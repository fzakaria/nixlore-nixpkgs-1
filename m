From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lacuscore: 1.10.0 -> 1.10.6
Date: Mon, 22 Jul 2024 10:07:54 +0000
Message-ID: <329119.patch.4f47d50ea4c6@nixpkgs.nixlore.dev>
In-Reply-To: <329119@nixpkgs.nixlore.dev>
References: <329119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329119/commits/4f47d50ea4c6f2572ad69a6a50d7259a2ef02a93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/LacusCore/compare/refs/tags/v1.10.0...v1.10.6

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.10.6
---
 pkgs/development/python-modules/lacuscore/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index 9a6db9930256..5525419d46ad 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   playwrightcapture,
   poetry-core,
+  pydantic,
   pythonOlder,
   redis,
   requests,
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "lacuscore";
-  version = "1.10.0";
+  version = "1.10.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,10 +26,11 @@ buildPythonPackage rec {
     owner = "ail-project";
     repo = "LacusCore";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hbMMKV/LJSfCgl293Tm4kkpwoYYpgydV/reri9ONj+4=";
+    hash = "sha256-lFtj1xIvKnXMtb/fcQWSXKKV8Ne6cSHbKYwLFY4M07M=";
   };
 
   pythonRelaxDeps = [
+    "pydantic"
     "redis"
     "requests"
   ];
@@ -41,6 +43,7 @@ buildPythonPackage rec {
     defang
     dnspython
     playwrightcapture
+    pydantic
     redis
     requests
     sphinx
