From: "JacobMetz" <jakecmetz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Restore markdown links and comments in ntfy-sh.nix
Date: Fri, 22 Nov 2024 22:00:39 +0000
Message-ID: <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
In-Reply-To: <358260@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260/commits/bcba9bea2715fff2ad9ae7eef423d049762e51a0
X-GitHub-Login: user12349872398470129740892375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ntfy-sh.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index d2791053052d..c749c7f4cb6e 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -7,7 +7,7 @@ in
 
 {
   options.services.ntfy-sh = {
-    enable = lib.mkEnableOption "ntfy-sh, a push notification service";
+    enable = lib.mkEnableOption "[ntfy-sh](https://ntfy.sh), a push notification service";
 
     package = lib.mkPackageOption pkgs "ntfy-sh" { };
 
@@ -73,8 +73,7 @@ in
       '';
 
       description = ''
-        Configuration for ntfy.sh, supported values are documented at
-        <https://ntfy.sh/docs/config/#config-options>
+        Configuration for ntfy.sh, supported values are [here](https://ntfy.sh/docs/config/#config-options).
       '';
     };
   };
@@ -84,6 +83,7 @@ in
       configuration = settingsFormat.generate "server.yml" cfg.settings;
     in
     lib.mkIf cfg.enable {
+      # to configure access control via the cli
       environment = {
         etc."ntfy/server.yml".source = configuration;
         systemPackages = [ cfg.package ];
@@ -134,6 +134,7 @@ in
           RestrictNamespaces = true;
           RestrictRealtime = true;
           MemoryDenyWriteExecute = true;
+          # Upstream Recommandation
           LimitNOFILE = 20500;
         };
       };
