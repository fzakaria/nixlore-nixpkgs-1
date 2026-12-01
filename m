From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smpmgr: 0.18.1 -> 0.20.3
Date: Tue, 01 Dec 2026 17:20:01 +0000
Message-ID: <596191.patch.5df1cb2c15b8@nixpkgs.nixlore.dev>
In-Reply-To: <596191@nixpkgs.nixlore.dev>
References: <596191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596191/commits/5df1cb2c15b8df41d498aa43451fb9230aabfe6d
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.19.1 accepts typer up to 0.27. Nixpkgs now has this version,
thus remove the typer relax.

Version 0.20.3 pins smpclient to 7.4.0, but nixpkgs has 7.5.0. smpmgr
calls upload(image, slot), which works with smpclient 7.5.0 and gives
only a DeprecationWarning. Thus relax the smpclient pin.

Add rich to the dependencies, because upstream declares it as a
direct dependency.

Version 0.20.0 adds the "image slot-info" command. Version 0.20.3 marks
an uploaded image that is not the running image, whatever --slot is.

Changelog: https://github.com/intercreate/smpmgr/compare/0.18.1...0.20.3
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sm/smpmgr/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
index 5d1506b9789d..7ce8ca795b4d 100644
--- a/pkgs/by-name/sm/smpmgr/package.nix
+++ b/pkgs/by-name/sm/smpmgr/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smpmgr";
-  version = "0.18.1";
+  version = "0.20.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intercreate";
     repo = "smpmgr";
     tag = finalAttrs.version;
-    hash = "sha256-Kcd6D995bS9GbytkTPam0KKuqNjuajMjDMfKx7TWm20=";
+    hash = "sha256-O9BxVYk/9hozRaLukBbHvlOuhC7+ZHj32IhvhUZn48M=";
   };
 
   build-system = with python3Packages; [
@@ -22,16 +22,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     poetry-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "typer"
-    "smpclient"
-  ];
+  pythonRelaxDeps = [ "smpclient" ];
 
   dependencies =
     with python3Packages;
     [
       click
       readchar
+      rich
       smpclient
       typer
     ]
