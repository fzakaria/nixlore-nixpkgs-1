From: "FadenB" <fadenb@utzutzutz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkchecker: 10.2.1 -> 10.4.0
Date: Sun, 18 Feb 2024 20:18:01 +0000
Message-ID: <289833.patch.184fe4407957@nixpkgs.nixlore.dev>
In-Reply-To: <289833@nixpkgs.nixlore.dev>
References: <289833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289833/commits/184fe44079573bc534a162dc490ca253ebadd6f3
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to latest version, updated disabled tests (some were removed
upstream, newly ignored one fails due to attempting to write on
locations not allowed during build).
---
 pkgs/tools/networking/linkchecker/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 018da51f7701..bd0908a2027f 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "linkchecker";
-  version = "10.2.1";
+  version = "10.4.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-z7Qp74cai8GfsxB4n9dSCWQepp0/4PimFiRJQBaVSoo=";
+    hash = "sha256-2+zlVjkGFeozlJX/EZpGtmjxeB+1B8L3L68hfImKb2A=";
   };
 
   nativeBuildInputs = [
@@ -44,8 +44,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   disabledTestPaths = [
-    "tests/checker/telnetserver.py"
-    "tests/checker/test_telnet.py"
+    "tests/test_linkchecker.py"
   ] ++ lib.optionals stdenv.isDarwin [
     "tests/checker/test_content_allows_robots.py"
     "tests/checker/test_http*.py"
