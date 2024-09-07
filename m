From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] fixup! nixos/home-assistant: improve option names, descriptions and examples
Date: Sat, 07 Sep 2024 04:02:59 +0000
Message-ID: <340251.patch.31603f631b9e@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/31603f631b9ef2d20b0fcd56c2588844889cbce2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index b7c3c01efa6c..1a2f79d99076 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -553,13 +553,13 @@ in {
         '' else ''
           ln -fs /etc/home-assistant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
         '';
-        copyCustomLovelaceModules = if cfg.lovelaceResourcePackages != [] then ''
+        copyLovelaceResources = if cfg.lovelaceResourcePackages != [] then ''
           mkdir -p "${cfg.configDir}/www"
           ln -fns ${lovelaceResourcesDirectory} "${cfg.configDir}/www/nixos-lovelace-modules"
         '' else ''
           rm -f "${cfg.configDir}/www/nixos-lovelace-modules"
         '';
-        copyCustomComponents = ''
+        copyIntegrationPackages = ''
           mkdir -p "${cfg.configDir}/custom_components"
 
           # remove components symlinked in from below the /nix/store
@@ -581,8 +581,8 @@ in {
       in
         (optionalString (cfg.config != null) copyConfig) +
         (optionalString (cfg.lovelaceConfig != null) copyLovelaceConfig) +
-        copyCustomLovelaceModules +
-        copyCustomComponents
+        copyLovelaceResources +
+        copyIntegrationPackages
       ;
       environment.PYTHONPATH = package.pythonPath;
       serviceConfig = let
