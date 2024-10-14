From: "jmir1" <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: Fix ip command with usev4 and usev6
Date: Mon, 14 Oct 2024 20:57:23 +0000
Message-ID: <348622.patch.2a7dec9be785@nixpkgs.nixlore.dev>
In-Reply-To: <348622@nixpkgs.nixlore.dev>
References: <348622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348622/commits/2a7dec9be7851b429cb3256121e75d7d9302a9e4
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ddclient.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index da76ff5153d6..90a3993df686 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -222,7 +222,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       restartTriggers = lib.optional (cfg.configFile != null) cfg.configFile;
-      path = lib.optional (lib.hasPrefix "if," cfg.use) pkgs.iproute2;
+      path = lib.optional (lib.hasPrefix "if," cfg.use || lib.hasPrefix "if," cfg.usev4 || lib.hasPrefix "if," cfg.usev6) pkgs.iproute2;
 
       serviceConfig = {
         DynamicUser = true;
