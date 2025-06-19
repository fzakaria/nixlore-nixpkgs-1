From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/autossh: allow monitoringPort to specify the second port as well
Date: Thu, 19 Jun 2025 18:36:21 +0000
Message-ID: <418228.patch.f116a6010071@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/f116a60100715860d555d930a5da297587a6f75f
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/autossh.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 5efc9f756756..807612683f53 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -28,13 +28,17 @@ in
                 description = "Name of the user the AutoSSH session should run as";
               };
               monitoringPort = lib.mkOption {
-                type = lib.types.int;
+                type = lib.types.oneOf [
+                  lib.types.int
+                  lib.types.str
+                ];
                 default = 0;
                 example = 20000;
                 description = ''
-                  Port to be used by AutoSSH for peer monitoring. Note, that
-                  AutoSSH also uses mport+1. Value of 0 disables the keep-alive
-                  style monitoring
+                  Port to be used by AutoSSH for peer monitoring. Can be an integer,
+                  in which case AutoSSH also uses mport+1. If it is a string, should
+                  be in the format of port:port to use both instead of mport+1.
+                  A value of 0 disables the keep-alive style monitoring.
                 '';
               };
               sshArgs = lib.mkOption {
