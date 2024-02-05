From: "Princess Chloe" <lolbummer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: add wall to upsmon path
Date: Mon, 05 Feb 2024 22:57:59 +0000
Message-ID: <286582.patch.c9eb7b5fecb8@nixpkgs.nixlore.dev>
In-Reply-To: <286582@nixpkgs.nixlore.dev>
References: <286582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286582/commits/c9eb7b5fecb80fae1d3246a0e7319bf041cfc3ed
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 63afb5deb5bd..4960682e532d 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -513,6 +513,7 @@ in
       description = "Uninterruptible Power Supplies (Monitor)";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.unixtools.wall ];
       serviceConfig = {
         Type = "forking";
         ExecStartPre = "${createUpsmonConf}";
