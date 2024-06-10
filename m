From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waypaper: build with pypaBuildHook
Date: Mon, 10 Jun 2024 08:40:14 +0000
Message-ID: <318734.patch.eab0c8fb5ce8@nixpkgs.nixlore.dev>
In-Reply-To: <318734@nixpkgs.nixlore.dev>
References: <318734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318734/commits/eab0c8fb5ce89c0b819fc6d2cd1dea8221cad39f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waypaper/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
index 29b8072318f3..924a7e766a70 100644
--- a/pkgs/applications/misc/waypaper/default.nix
+++ b/pkgs/applications/misc/waypaper/default.nix
@@ -9,6 +9,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "waypaper";
   version = "2.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
@@ -22,14 +23,17 @@ python3.pkgs.buildPythonApplication rec {
     wrapGAppsHook3
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies = [
     python3.pkgs.pygobject3
     python3.pkgs.platformdirs
     python3.pkgs.importlib-metadata
     python3.pkgs.pillow
-    killall
   ];
 
+  propagatedBuildInputs = [ killall ];
+
   # has no tests
   doCheck = false;
 
