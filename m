From: "PedroHLC" <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cgit: drop superfluos git-http-backend
Date: Wed, 07 Aug 2024 11:39:42 +0000
Message-ID: <332977.patch.a8f7efdae652@nixpkgs.nixlore.dev>
In-Reply-To: <332977@nixpkgs.nixlore.dev>
References: <332977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332977/commits/a8f7efdae652a27c1790e22eedd64ac62400ab71
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cgit.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index cdd316dd99d2..fbde5903f177 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -206,15 +206,6 @@ in
               '';
             })
         ) // {
-          "~ ${regexLocation cfg}/.+/(info/refs|git-upload-pack)" = {
-            fastcgiParams = rec {
-              SCRIPT_FILENAME = "${pkgs.git}/libexec/git-core/git-http-backend";
-              GIT_HTTP_EXPORT_ALL = "1";
-              GIT_PROJECT_ROOT = gitProjectRoot name cfg;
-              HOME = GIT_PROJECT_ROOT;
-            };
-            extraConfig = mkFastcgiPass name cfg;
-          };
           "${stripLocation cfg}/" = {
             fastcgiParams = {
               SCRIPT_FILENAME = "${cfg.package}/cgit/cgit.cgi";
