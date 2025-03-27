From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yle-dl: 20240706 -> 20250316
Date: Thu, 27 Mar 2025 12:35:51 +0000
Message-ID: <393708.patch.0a0da6ded53a@nixpkgs.nixlore.dev>
In-Reply-To: <393708@nixpkgs.nixlore.dev>
References: <393708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393708/commits/0a0da6ded53a8ee683c6344247a3f32b8ec65aca
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project has migrated to using pyproject.
---
 pkgs/by-name/yl/yle-dl/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yl/yle-dl/package.nix b/pkgs/by-name/yl/yle-dl/package.nix
index 0094b450cff9..25579121bce6 100644
--- a/pkgs/by-name/yl/yle-dl/package.nix
+++ b/pkgs/by-name/yl/yle-dl/package.nix
@@ -12,15 +12,17 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yle-dl";
-  version = "20240706";
+  version = "20250316";
 
   src = fetchFromGitHub {
     owner = "aajanki";
     repo = "yle-dl";
-    rev = version;
-    hash = "sha256-X5fkcJgTVGASoVvvshGWUFNzB1V4KMSKgwoxzP62mxc=";
+    rev = "releases/${version}";
+    hash = "sha256-8cJVaoZRKAR/mkRebpgMfwOWIdDySS8q6Dc2kanr4SE=";
   };
 
+  pyproject = true;
+
   propagatedBuildInputs = with python3Packages; [
     attrs
     configargparse
@@ -29,6 +31,9 @@ python3Packages.buildPythonApplication rec {
     lxml
     requests
   ];
+  buildInputs = with python3Packages; [
+    flit-core
+  ];
   pythonPath = [
     rtmpdump
     php
