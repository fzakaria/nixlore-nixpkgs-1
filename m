From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] fixup! nixos/home-assistant: improve option names, descriptions and examples
Date: Sat, 07 Sep 2024 04:02:58 +0000
Message-ID: <340251.patch.9124913cb1c1@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/9124913cb1c18b4b7c14c691cc808a96c7eeacfd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 0c74282bfc1e..b7c3c01efa6c 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -102,7 +102,7 @@ let
   # Create a directory that holds all lovelace modules
   lovelaceResourcesDirectory = pkgs.buildEnv {
     name = "home-assistant-custom-lovelace-modules";
-    paths = cfg.customLovelaceModules;
+    paths = cfg.lovelaceResourcePackages;
   };
 
   # Create parts of the lovelace config that reference lovelave modules as resources
@@ -553,7 +553,7 @@ in {
         '' else ''
           ln -fs /etc/home-assistant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
         '';
-        copyCustomLovelaceModules = if cfg.customLovelaceModules != [] then ''
+        copyCustomLovelaceModules = if cfg.lovelaceResourcePackages != [] then ''
           mkdir -p "${cfg.configDir}/www"
           ln -fns ${lovelaceResourcesDirectory} "${cfg.configDir}/www/nixos-lovelace-modules"
         '' else ''
