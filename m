From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/pr-tracker: remove default sourceUrl
Date: Tue, 13 Aug 2024 21:36:07 +0000
Message-ID: <334482.patch.99c482fb0c80@nixpkgs.nixlore.dev>
In-Reply-To: <334482@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482/commits/99c482fb0c8095799f1897fbb09ebc6b7356380f
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pr-tracker.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
index 490c66bacd27..1602586d6664 100644
--- a/nixos/modules/services/web-apps/pr-tracker.nix
+++ b/nixos/modules/services/web-apps/pr-tracker.nix
@@ -9,7 +9,12 @@ let
   inherit (lib.lists) optionals;
   inherit (lib.attrsets) optionalAttrs;
   inherit (lib.strings) concatStringsSep escapeShellArg;
-  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
+  inherit (lib.options)
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    literalExpression
+    ;
 
   cfg = config.services.pr-tracker;
   dataDir = "/var/lib/pr-tracker";
@@ -118,9 +123,7 @@ in
 
     sourceUrl = mkOption {
       type = types.str;
-      example = "https://github.com/me/my-pr-tracker-fork";
-      default = cfg.package.meta.homepage or "https://git.qyliss.net/pr-tracker";
-      defaultText = "https://git.qyliss.net/pr-tracker";
+      example = literalExpression "pkgs.pr-tracker.meta.homepage";
       description = ''
         The URL where users can download the program's source code.
       '';
