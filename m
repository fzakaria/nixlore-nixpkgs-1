From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/xe-guest-utilities: differentiate Citrix's XenServer from upstream Xen
Date: Wed, 11 Sep 2024 01:02:10 +0000
Message-ID: <341129.patch.50c56cfa4ca6@nixpkgs.nixlore.dev>
In-Reply-To: <341129@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129/commits/50c56cfa4ca63a2de88e6b52c9e5e322120783d2
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have a module that enables the upstream Xen Guest Agent, so
we shouldn't tell users Citrix's XenServer tools are the main Xen
guest utilities.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/virtualisation/xe-guest-utilities.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/xe-guest-utilities.nix b/nixos/modules/virtualisation/xe-guest-utilities.nix
index c50a2e7beeb9..21b2246ccfd9 100644
--- a/nixos/modules/virtualisation/xe-guest-utilities.nix
+++ b/nixos/modules/virtualisation/xe-guest-utilities.nix
@@ -8,11 +8,7 @@ let
   cfg = config.services.xe-guest-utilities;
 in
 {
-  options = {
-    services.xe-guest-utilities = {
-      enable = lib.mkEnableOption "the XenServer guest utilities daemon";
-    };
-  };
+  options.services.xe-guest-utilities.enable = lib.mkEnableOption "the Citrix's XenServer guest utilities daemon";
   config = lib.mkIf cfg.enable {
     services.udev.packages = [ pkgs.xe-guest-utilities ];
     systemd.tmpfiles.rules = [ "d /run/xenstored 0755 - - -" ];
