From: "Jonas Sander" <29028262+Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Rename `manageScriptPackage` to `manage`.
Date: Fri, 09 May 2025 15:00:19 +0000
Message-ID: <405610.patch.b88d775520c0@nixpkgs.nixlore.dev>
In-Reply-To: <405610@nixpkgs.nixlore.dev>
References: <405610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405610/commits/b88d775520c0a4396dbc03d370a0328d2bf5dcee
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index e94038641878..87734ba3e80f 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -367,7 +367,7 @@ in
       '';
     };
 
-    manageScriptPackage = lib.mkOption {
+    manage = lib.mkOption {
       type = lib.types.package;
       readOnly = true;
       description = ''
@@ -381,7 +381,7 @@ in
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        services.paperless.manageScriptPackage = manage;
+        services.paperless.manage = manage;
         environment.systemPackages = [ manage ];
 
         services.redis.servers.paperless.enable = lib.mkIf enableRedis true;
