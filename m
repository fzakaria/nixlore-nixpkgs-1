From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/loki: Start Loki after the network comes online
Date: Wed, 15 May 2024 16:34:44 +0000
Message-ID: <311991.patch.8e02b5f478f6@nixpkgs.nixlore.dev>
In-Reply-To: <311991@nixpkgs.nixlore.dev>
References: <311991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311991/commits/8e02b5f478f6fb15cabfe943c4173c454792cf8d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise Loki fails to reach S3 stores after it comes up.
---
 nixos/modules/services/monitoring/loki.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
index ba63f95e7f1a..5acb92e3d804 100644
--- a/nixos/modules/services/monitoring/loki.nix
+++ b/nixos/modules/services/monitoring/loki.nix
@@ -93,6 +93,8 @@ in {
 
     systemd.services.loki = {
       description = "Loki Service Daemon";
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = let
