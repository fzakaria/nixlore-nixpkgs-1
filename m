From: "Edward Hesketh" <inbox@edwardh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ncps: wait for network-online.target
Date: Thu, 10 Apr 2025 14:04:09 +0000
Message-ID: <397685.patch.858be225130d@nixpkgs.nixlore.dev>
In-Reply-To: <397685@nixpkgs.nixlore.dev>
References: <397685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397685/commits/858be225130df87572689f7c5a0c34093a811912
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncps will fail to start if it cannot reach the upstream caches during
startup, so waiting for the network to be online ensures it will start
successfully.
---
 nixos/modules/services/networking/ncps.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 12b51bf05217..89a6542bf01b 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -245,7 +245,8 @@ in
     systemd.services.ncps = {
       description = "ncps binary cache proxy service";
 
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
