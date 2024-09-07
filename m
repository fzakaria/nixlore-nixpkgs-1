From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/tests/home-assistant: update option names
Date: Sat, 07 Sep 2024 04:02:53 +0000
Message-ID: <340251.patch.4854485e1926@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/4854485e1926ed70f5bec22e518f6324d8efe755
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/home-assistant.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index d1c969dc8c67..1188bfcdf48e 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -35,24 +35,24 @@ in {
       });
 
       # provide component dependencies explicitly from the module
-      extraComponents = [
+      integrations = [
         "mqtt"
       ];
 
       # provide package for postgresql support
-      extraPackages = python3Packages: with python3Packages; [
+      extraPythonPackages = python3Packages: with python3Packages; [
         psycopg2
       ];
 
-      # test loading custom components
-      customComponents = with pkgs.home-assistant-custom-components; [
+      # test loading community maintained integration packages
+      integrationPackages = with pkgs.home-assistant-custom-components; [
         prometheus_sensor
         # tests loading multiple components from a single package
         spook
       ];
 
-      # test loading lovelace modules
-      customLovelaceModules = with pkgs.home-assistant-custom-lovelace-modules; [
+      # test loading lovelace resource modules
+      lovelaceResourcePackages = with pkgs.home-assistant-custom-lovelace-modules; [
         mini-graph-card
       ];
 
@@ -131,8 +131,8 @@ in {
     specialisation.removeCustomThings = {
       inheritParentConfig = true;
       configuration.services.home-assistant = {
-        customComponents = lib.mkForce [];
-        customLovelaceModules = lib.mkForce [];
+        integrationPackages = lib.mkForce [];
+        lovelaceResourcePackages = lib.mkForce [];
       };
     };
   };
