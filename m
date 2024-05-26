From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/ncdns: remove dead code, mark unused parameters with `_`
Date: Sun, 26 May 2024 20:00:37 +0000
Message-ID: <314933.patch.b375b56327f6@nixpkgs.nixlore.dev>
In-Reply-To: <314933@nixpkgs.nixlore.dev>
References: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933/commits/b375b56327f6c8ea3756dfd3d79fddeb17e96a05
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found using `deadnix`.
---
 nixos/modules/services/networking/ncdns.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index 6de8248bbee8..011cdd5adaf6 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -4,7 +4,6 @@ let
   cfg  = cfgs.ncdns;
 
   dataDir  = "/var/lib/ncdns";
-  username = "ncdns";
 
   format = pkgs.formats.toml {};
 
@@ -19,7 +18,7 @@ let
   needsKeygen = lib.all lib.id (lib.flip lib.mapAttrsToList cfg.dnssec.keys
     (n: v: v == lib.getAttr n defaultFiles));
 
-  mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
+  mkDefaultAttrs = lib.mapAttrs (_n: v: lib.mkDefault v);
 
 in
 
