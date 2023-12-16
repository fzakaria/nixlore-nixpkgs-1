From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/bind: fix missing defaults
Date: Sat, 16 Dec 2023 11:33:22 +0000
Message-ID: <274704.patch.ea77444f3805@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/ea77444f3805c9bf9b7bd9892a83bdc66a2c91f2
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder function for zone marks them as default but the module system
has no way to know this.

So we will make them default also in the module system.

This fixes an issue when you use the ACME test server setup without defining yourself
all your zones manually.
---
 nixos/modules/services/networking/bind.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 03c20f3fe3d3..795e855e4942 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -21,6 +21,7 @@ let
       };
       master = mkOption {
         description = "Master=false means slave server";
+        default = true;
         type = types.bool;
       };
       file = mkOption {
@@ -30,6 +31,7 @@ let
       masters = mkOption {
         type = types.listOf types.str;
         description = "List of servers for inclusion in stub and secondary zones.";
+        default = [ ];
       };
       slaves = mkOption {
         type = types.listOf types.str;
