From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantalaimon: 0.10.5 -> 0.10.6
Date: Thu, 17 Apr 2025 03:00:39 +0000
Message-ID: <399366.patch.05c443cd27e7@nixpkgs.nixlore.dev>
In-Reply-To: <399366@nixpkgs.nixlore.dev>
References: <399366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399366/commits/05c443cd27e7ad0f6cf9be68c9f57eaa2975fbf8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/pantalaimon/releases/tag/0.10.6
---
 .../networking/instant-messengers/pantalaimon/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
index 35e438c6a61f..1addd4fe76db 100644
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pantalaimon";
-  version = "0.10.5";
+  version = "0.10.6";
   pyproject = true;
 
   # pypi tarball miss tests
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "matrix-org";
     repo = "pantalaimon";
     rev = version;
-    hash = "sha256-yMhE3wKRbFHoL0vdFR8gMkNU7Su4FHbAwKQYADaaWpk=";
+    hash = "sha256-g+ZWarZnjlSOpD75yf53Upqj1qDlil7pdbfEsMAsjh0=";
   };
 
   build-system =
@@ -38,7 +38,6 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       aiohttp
-      appdirs
       attrs
       cachetools
       click
@@ -47,6 +46,7 @@ python3Packages.buildPythonApplication rec {
       logbook
       (matrix-nio.override { withOlm = true; })
       peewee
+      platformdirs
       prompt-toolkit
     ]
     ++ lib.optionals enableDbusUi optional-dependencies.ui;
