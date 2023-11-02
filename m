From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nixos/nsd: start before systemd-resolved.service to bind port 53
Date: Thu, 02 Nov 2023 07:59:03 +0000
Message-ID: <264967.patch.d81e81603e50@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/d81e81603e50850ff4734729492c9ce3aae222a6
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nsd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index b17416c1e3d3..95ca2881ea82 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -941,6 +941,8 @@ in
       description = "NSD authoritative only domain name service";
 
       after = [ "network.target" ];
+      # Ensure that knot can bind port 53 before systemd-resolved's stub resolver attempts to.
+      before = [ "systemd-resolved.service" ];
       wantedBy = [ "multi-user.target" ];
 
       startLimitBurst = 4;
