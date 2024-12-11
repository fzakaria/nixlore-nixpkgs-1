From: "Alexander Ivanov" <saiv46.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zapret: fixed udp port definition
Date: Wed, 11 Dec 2024 18:45:44 +0000
Message-ID: <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
In-Reply-To: <364313@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313/commits/977f4abae0a7c784489f25853bf99d8f657e0f35
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 684ceab09530..00e3b3bb6147 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -193,7 +193,7 @@ in
       # Route system traffic via service for specified ports.
       (lib.mkIf cfg.configureFirewall (
         let
-          udpPorts = lib.concatStringsSep "," cfg.udpPorts;
+          udpPorts = lib.concatStringsSep "," (builtins.map (builtins.replaceStrings [":"] ["-"]) cfg.udpPorts);
         in
         lib.mkMerge [
           (lib.mkIf config.networking.nftables.enable {
