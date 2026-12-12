From: "Itzik" <itzik@koyfman.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/solaar: order user service after graphical-session.target
Date: Sat, 12 Dec 2026 12:48:42 +0000
Message-ID: <601326.patch.b89fd85801b5@nixpkgs.nixlore.dev>
In-Reply-To: <601326@nixpkgs.nixlore.dev>
References: <601326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601326/commits/b89fd85801b5aad2256c9acdcc94797a796491d6
X-GitHub-Login: koyfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/solaar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
index 320e8559b8db..b101f4500dea 100644
--- a/nixos/modules/programs/solaar.nix
+++ b/nixos/modules/programs/solaar.nix
@@ -68,7 +68,7 @@ in
       description = "Solaar, the open source driver for Logitech devices";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
-      after = [ "dbus.service" ];
+      after = [ "graphical-session.target" ];
       serviceConfig = {
         Type = "simple";
         ExecStart = lib.escapeShellArgs (
