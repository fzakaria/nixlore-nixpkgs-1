From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.radian: Added passthru.updateScript
Date: Tue, 25 Jun 2024 12:55:38 +0000
Message-ID: <322411.patch.c281fbe8f052@nixpkgs.nixlore.dev>
In-Reply-To: <322411@nixpkgs.nixlore.dev>
References: <322411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322411/commits/c281fbe8f052be61d93795a93f33a113569959a2
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index fd185ac7be4b..cfa09ad2c579 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -15,6 +15,7 @@
   R,
   rPackages,
   pythonOlder,
+  nix-update-script
 }:
 
 buildPythonPackage rec {
@@ -70,6 +71,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "radian" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "21 century R console";
     mainProgram = "radian";
