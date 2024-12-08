From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/45] python312Packages.aiostreammagic: 2.8.5 -> 2.10.0
Date: Sun, 08 Dec 2024 16:08:13 +0000
Message-ID: <363268.patch.98d063273db4@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/98d063273db478b53ebc5529bf2f979673a24397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noahhusby/aiostreammagic/releases/tag/2.10.0
---
 .../python-modules/aiostreammagic/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiostreammagic/default.nix b/pkgs/development/python-modules/aiostreammagic/default.nix
index ce01f37d6c59..3e5ebb220eac 100644
--- a/pkgs/development/python-modules/aiostreammagic/default.nix
+++ b/pkgs/development/python-modules/aiostreammagic/default.nix
@@ -1,18 +1,18 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
   orjson,
   poetry-core,
   pythonOlder,
-  websockets,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiostreammagic";
-  version = "2.8.5";
+  version = "2.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,17 +21,15 @@ buildPythonPackage rec {
     owner = "noahhusby";
     repo = "aiostreammagic";
     rev = "refs/tags/${version}";
-    hash = "sha256-1/9cpdKRr7O4Ji34OSkbBudSedTAt50oGZBc88XNI18=";
+    hash = "sha256-CFd8/nyE3hLbmzO/MJEnllIe2MvfD/jkGIpNdYxI8N0=";
   };
 
-  pythonRelaxDeps = [ "websockets" ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
+    aiohttp
     mashumaro
     orjson
-    websockets
     yarl
   ];
 
