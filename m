From: "V3ntus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fmt: run editorconfig-checker and nixpkgs-fmt
Date: Mon, 06 May 2024 14:37:33 +0000
Message-ID: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/cc90d5e2ef035c730b103fc0431c832483da53aa
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/wazuh/wazuh.nix | 7 ++++---
 pkgs/by-name/wa/wazuh/package.nix               | 5 +++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
index 1eaeb90d32c4..5331611cdfb7 100644
--- a/nixos/modules/services/security/wazuh/wazuh.nix
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -7,7 +7,8 @@ let
   cfg = config.services.wazuh;
   pkg = config.services.wazuh.package;
   generatedConfig = import ./generate-agent-config.nix { cfg = config.services.wazuh; pkgs = pkgs; };
-in {
+in
+{
   options = {
     services.wazuh = {
       agent = {
@@ -56,7 +57,7 @@ in {
     };
   };
 
-  config = lib.mkIf ( cfg.agent.enable ) {
+  config = lib.mkIf (cfg.agent.enable) {
     environment.systemPackages = [ pkg ];
 
     users.users.${ wazuhUser } = {
@@ -66,7 +67,7 @@ in {
       home = stateDir;
     };
 
-    users.groups.${ wazuhGroup } = {};
+    users.groups.${ wazuhGroup } = { };
 
     systemd.tmpfiles.rules = [
       "d ${stateDir} 0750 ${wazuhUser} ${wazuhGroup}"
diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
index e289735c8d1b..64a0f60fd317 100644
--- a/pkgs/by-name/wa/wazuh/package.nix
+++ b/pkgs/by-name/wa/wazuh/package.nix
@@ -133,7 +133,8 @@ let
         sha256 = "sha256-KyLoWzUsffVQukCKQiUeUejf+myRqi4ftIBKsxf/vKA=";
       })
   ];
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "wazuh-agent";
   version = "4.7.3";
 
@@ -153,7 +154,7 @@ in stdenv.mkDerivation rec {
   };
 
   workingDirectory = "${builtins.currentSystem}-src";
-  
+
   env = {
     OSSEC_LIBS = "-lzstd";
   };
