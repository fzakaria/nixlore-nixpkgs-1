From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kikit: add updateScript
Date: Mon, 07 Jul 2025 08:16:46 +0000
Message-ID: <423141.patch.435e9536f0f7@nixpkgs.nixlore.dev>
In-Reply-To: <423141@nixpkgs.nixlore.dev>
References: <423141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423141/commits/435e9536f0f7882820f2a5dc6840e375e6c66cbe
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 8f24acfff73e..b4d4565d76e4 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -20,6 +20,7 @@
   versioneer,
   shapely,
   setuptools,
+  nix-update-script,
 }:
 let
   solidpython = callPackage ./solidpython { };
@@ -95,6 +96,8 @@ buildPythonApplication rec {
     cd test/units
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Automation for KiCAD boards";
     homepage = "https://github.com/yaqwsx/KiKit/";
