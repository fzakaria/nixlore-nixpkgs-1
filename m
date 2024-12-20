From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.freebox-api: 1.1.0 -> 1.2.1
Date: Fri, 20 Dec 2024 13:00:06 +0000
Message-ID: <366805.patch.5db09b6f6c18@nixpkgs.nixlore.dev>
In-Reply-To: <366805@nixpkgs.nixlore.dev>
References: <366805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366805/commits/5db09b6f6c1860ba208beeee92e46164dd5a1def
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hacf-fr/freebox-api/releases/tag/v1.2.1
---
 .../python-modules/freebox-api/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
index ec5df3641737..9aeb01139bed 100644
--- a/pkgs/development/python-modules/freebox-api/default.nix
+++ b/pkgs/development/python-modules/freebox-api/default.nix
@@ -11,25 +11,25 @@
 
 buildPythonPackage rec {
   pname = "freebox-api";
-  version = "1.1.0";
-  format = "pyproject";
+  version = "1.2.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-3i9I2RRRxLgyfzegnqjO4g+ad1v4phx6xa8HpWP1cck=";
+    repo = "freebox-api";
+    tag = "v${version}";
+    hash = "sha256-a4d7fjSPBcVlCkY8y7dTLPW949YUg9wD62kQxJRxp0I=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
   pythonRelaxDeps = [ "urllib3" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     urllib3
   ];
