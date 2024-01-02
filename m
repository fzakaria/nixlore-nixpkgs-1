From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: fix transport plugin exe name
Date: Tue, 02 Jan 2024 18:43:54 +0000
Message-ID: <278324.patch.29211436eba5@nixpkgs.nixlore.dev>
In-Reply-To: <278324@nixpkgs.nixlore.dev>
References: <278324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278324/commits/29211436eba5a4a9358882f2c5336dffbb88b119
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0929716b020676b5bf337c13db3ae51cfbf46134)
---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 9e786eb2bf06..834280f5ba23 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -859,7 +859,7 @@ in
           BridgeRelay = true;
           ExtORPort.port = mkDefault "auto";
           ServerTransportPlugin.transports = mkDefault ["obfs4"];
-          ServerTransportPlugin.exec = mkDefault "${pkgs.obfs4}/bin/obfs4proxy managed";
+          ServerTransportPlugin.exec = mkDefault "${lib.getExe pkgs.obfs4} managed";
         } // optionalAttrs (cfg.relay.role == "private-bridge") {
           ExtraInfoStatistics = false;
           PublishServerDescriptor = false;
