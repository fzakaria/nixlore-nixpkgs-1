From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/guix: fix url substitutions
Date: Sun, 10 Mar 2024 09:35:34 +0000
Message-ID: <294686.patch.f1210510fe49@nixpkgs.nixlore.dev>
In-Reply-To: <294686@nixpkgs.nixlore.dev>
References: <294686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294686/commits/f1210510fe497fa0ab17d4ccf78cb732a5f3e6b1
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/guix/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 52f5e86f59e4..2ad30469ac4f 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -259,11 +259,6 @@ in
 
   config = lib.mkIf cfg.enable (lib.mkMerge [
     {
-      services.guix.extraArgs =
-        lib.optionals (cfg.substituters.urls != [ ]) [
-          "--substitute-urls='${lib.concatStringsSep " " cfg.substituters.urls}'"
-        ];
-
       environment.systemPackages = [ package ];
 
       users.users = guixBuildUsers cfg.nrBuildUsers;
@@ -282,6 +277,8 @@ in
         script = ''
           ${lib.getExe' package "guix-daemon"} \
             --build-users-group=${cfg.group} \
+            ${lib.optionalString (cfg.substituters.urls != [ ])
+              "--substitute-urls='${lib.concatStringsSep " " cfg.substituters.urls}'"} \
             ${lib.escapeShellArgs cfg.extraArgs}
         '';
         serviceConfig = {
