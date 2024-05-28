From: "Sam Grimee" <sgrimee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/librenms: fix artisan wrapper
Date: Tue, 28 May 2024 16:15:36 +0000
Message-ID: <315390.patch.9fb7f4f52c72@nixpkgs.nixlore.dev>
In-Reply-To: <315390@nixpkgs.nixlore.dev>
References: <315390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315390/commits/9fb7f4f52c72c14dd3a4e950e309be63edfacdd7
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes how the librenms-artisan wrapper passes arguments to allow invocations with multiple complex parameters to work.
---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 85a0c7861dee..bf50fa6e6662 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -32,7 +32,7 @@ let
     if [[ "$USER" != ${cfg.user} ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
     fi
-    $sudo ${package}/artisan $*
+    $sudo ${package}/artisan "$@"
   '';
 
   lnmsWrapper = pkgs.writeShellScriptBin "lnms" ''
