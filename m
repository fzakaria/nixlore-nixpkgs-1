From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.gitea: add extraRootConfig
Date: Mon, 25 Dec 2023 03:59:23 +0000
Message-ID: <276615.patch.12d99596c81f@nixpkgs.nixlore.dev>
In-Reply-To: <276615@nixpkgs.nixlore.dev>
References: <276615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276615/commits/12d99596c81ffc15a98d342b2d7ac2744ee23769
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extraConfig is amended to the bottom of the configuration file,
meaning that there previously existed no mechanism to emit top-level
options (which is required in some cases). Add extraRootConfig to
expose this functionality.
---
 nixos/modules/services/misc/gitea.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index d0135b2ba7ac..447581ccbcf9 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -16,6 +16,7 @@ let
     RUN_USER = ${cfg.user}
     RUN_MODE = prod
     WORK_PATH = ${cfg.stateDir}
+    ${optionalString (cfg.extraRootConfig != null) cfg.extraRootConfig}
 
     ${generators.toINI {} cfg.settings}
 
@@ -383,10 +384,16 @@ in
         };
       };
 
+      extraRootConfig = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = lib.mdDoc "Configuration lines appended to the top of the gitea configuration file.";
+      };
+
       extraConfig = mkOption {
         type = with types; nullOr str;
         default = null;
-        description = lib.mdDoc "Configuration lines appended to the generated gitea configuration file.";
+        description = lib.mdDoc "Configuration lines appended to the end of the generated gitea configuration file.";
       };
     };
   };
