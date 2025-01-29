From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] (IN PROGRESS) conf to yaml conversion
Date: Wed, 29 Jan 2025 19:59:03 +0000
Message-ID: <377801.patch.954ff71bc305@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/954ff71bc305369d8ea6838f755b4cb23052d8b8
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 52 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 6e75c468e33a..1898ce6eb5aa 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -19,16 +19,27 @@ in
     enable = mkEnableOption "PowerDNS Recursor, a recursive DNS server";
 
     settings = mkOption {
+      description = ''
+        Global configuration transcribed in YAML format
+      '';
       type = types.submodule {
         options = {
 
           carbon = mkOption {
+            default = { };
+            description = ''
+              Global carbon configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           dnssec = mkOption {
+            default = { };
+            description = ''
+              Global dnssec configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
               options = {
@@ -51,12 +62,20 @@ in
           };
 
           ecs = mkOption {
+            default = { };
+            description = ''
+              Global ecs configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           incoming = mkOption {
+            default = { };
+            description = ''
+              Global incoming configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
               options = {
@@ -83,7 +102,7 @@ in
                 };
 
                 listen = mkOption {
-                  type = listOf types.str;
+                  type = types.listOf types.str;
                   default = [
                     "::"
                     "0.0.0.0"
@@ -105,36 +124,59 @@ in
           };
 
           logging = mkOption {
+            default = { };
+            description = ''
+              Global logging configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           nod = mkOption {
+            default = { };
+            description = ''
+              Global nod configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           outgoing = mkOption {
+            default = { };
+            description = ''
+              Global outgoing configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           packetcache = mkOption {
+            default = { };
+            description = ''
+              Global packetcache configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           recordcache = mkOption {
+            default = { };
+            description = ''
+              Global recordcache configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           recursor = mkOption {
+            description = ''
+              Global recursor configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
               options = {
@@ -181,12 +223,20 @@ in
           };
 
           snmp = mkOption {
+            default = { };
+            description = ''
+              Global snmp configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
             };
           };
 
           webservice = mkOption {
+            default = { };
+            description = ''
+              Global webservice configuration transcribed in YAML format
+            '';
             type = types.submodule {
               freeformType = settingsFormat.type;
               options = {
