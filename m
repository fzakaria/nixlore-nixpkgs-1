From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-server: 6.10.0 -> 6.14.0
Date: Mon, 28 Oct 2024 22:31:45 +0000
Message-ID: <351986.patch.46175cc857eb@nixpkgs.nixlore.dev>
In-Reply-To: <351986@nixpkgs.nixlore.dev>
References: <351986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351986/commits/46175cc857eb307cd3fc51d00c4b1cc4fcb8a0c9
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add updateScript for automatic updating
---
 pkgs/development/tools/devpi-server/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index c1dfc4841931..e32f0702e2aa 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -1,4 +1,5 @@
 { lib, fetchFromGitHub, buildPythonApplication
+, gitUpdater
 , pythonOlder
 , aiohttp
 , appdirs
@@ -29,7 +30,7 @@
 
 buildPythonApplication rec {
   pname = "devpi-server";
-  version = "6.10.0";
+  version = "6.14.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -38,7 +39,7 @@ buildPythonApplication rec {
     owner = "devpi";
     repo = "devpi";
     rev = "server-${version}";
-    hash = "sha256-JqYWWItdAgtUtiYSqxUd40tT7ON4oHiDA4/3Uhb01b8=";
+    hash = "sha256-j8iILbptUw8DUE9lFpjDp/VYzdJzmOYqM/RCnkpWdcA=";
   };
 
   sourceRoot = "${src.name}/server";
@@ -116,6 +117,11 @@ buildPythonApplication rec {
     };
   };
 
+  # devpi uses a monorepo for server,common,client and web
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "server-";
+  };
+
   meta = with lib;{
     homepage = "http://doc.devpi.net";
     description = "Github-style pypi index server and packaging meta tool";
