From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bat: fix settings type handling
Date: Sun, 23 Mar 2025 19:53:14 +0000
Message-ID: <392495.patch.010f3eadf9cb@nixpkgs.nixlore.dev>
In-Reply-To: <392495@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495/commits/010f3eadf9cb5cdeaa79dc2acd5932ef994609b7
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bat.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
index 5ccc87baf2c4..9d220cf7aa1c 100644
--- a/nixos/modules/programs/bat.nix
+++ b/nixos/modules/programs/bat.nix
@@ -18,6 +18,8 @@ let
     nameValuePair
     optionalString
     types
+    isBool
+    boolToString
     ;
   inherit (types) listOf package;
 
@@ -26,6 +28,15 @@ let
   settingsFormat = pkgs.formats.keyValue { listsAsDuplicateKeys = true; };
   inherit (settingsFormat) generate type;
 
+  recursiveToString =
+    value:
+    if isList value then
+      map recursiveToString value
+    else if isBool value then
+      boolToString value
+    else
+      toString value;
+
   initScript =
     {
       program,
@@ -97,12 +108,7 @@ in
     environment = {
       systemPackages = [ cfg.package ] ++ cfg.extraPackages;
       etc."bat/config".source = generate "bat-config" (
-        mapAttrs' (
-          name: value:
-          nameValuePair ("--" + name) (
-            if (isList value) then map (str: "\"${str}\"") value else "\"${value}\""
-          )
-        ) cfg.settings
+        mapAttrs' (name: value: nameValuePair ("--" + name) (recursiveToString value)) cfg.settings
       );
     };
 
