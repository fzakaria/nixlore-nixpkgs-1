From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.simsimd: 6.4.0 -> 6.4.1
Date: Tue, 01 Apr 2025 21:32:25 +0000
Message-ID: <395305.patch.efd5d7b04759@nixpkgs.nixlore.dev>
In-Reply-To: <395305@nixpkgs.nixlore.dev>
References: <395305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395305/commits/efd5d7b047594be468aeae7543e570139046faf7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ashvardanian/simsimd/compare/refs/tags/v6.4.0...v6.4.1

Changelog: https://github.com/ashvardanian/SimSIMD/releases/tag/v6.4.1
---
 pkgs/development/python-modules/simsimd/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/simsimd/default.nix b/pkgs/development/python-modules/simsimd/default.nix
index d61a2e529406..9069f0f539a0 100644
--- a/pkgs/development/python-modules/simsimd/default.nix
+++ b/pkgs/development/python-modules/simsimd/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "simsimd";
-  version = "6.4.0";
+  version = "6.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashvardanian";
     repo = "simsimd";
     tag = "v${version}";
-    hash = "sha256-o9GhLfFuH3mTE4V6DGyGwU7o3EfP4iEoxUfFvR5gtLc=";
+    hash = "sha256-4t3uCxQG0zSa2JLKE1d2G3OQLr+8E3ZDNnTf9LAYXsk=";
   };
 
   build-system = [
@@ -44,7 +44,11 @@ buildPythonPackage rec {
     changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/${src.tag}";
     description = "Portable mixed-precision BLAS-like vector math library for x86 and ARM";
     homepage = "https://github.com/ashvardanian/simsimd";
-    license = lib.licenses.asl20;
+    license = with lib.licenses; [
+      asl20
+      # or
+      bsd3
+    ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
