From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hickory-dns: give `settings.zone` a freeformType
Date: Sun, 08 Dec 2024 01:00:04 +0000
Message-ID: <363001.patch.3715bf4e98a1@nixpkgs.nixlore.dev>
In-Reply-To: <363001@nixpkgs.nixlore.dev>
References: <363001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363001/commits/3715bf4e98a10ebfa9ab5a35fed112854fafd432
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like the toplevel hickory-dns.settings, options here are handled by the
hickory-dns binary: users should be able to specify options that the
nixos module has overlooked.
---
 nixos/modules/services/networking/hickory-dns.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
index 6b99686958d7..1cd0b9901f1b 100644
--- a/nixos/modules/services/networking/hickory-dns.nix
+++ b/nixos/modules/services/networking/hickory-dns.nix
@@ -8,6 +8,7 @@ let
   );
 
   zoneType = lib.types.submodule ({ config, ... }: {
+    freeformType = toml.type;
     options = with lib; {
       zone = mkOption {
         type = types.str;
