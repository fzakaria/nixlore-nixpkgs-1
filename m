From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/traefik: inherit lib functions
Date: Sun, 25 Feb 2024 21:08:43 +0000
Message-ID: <291432.patch.2fc88b8c3ac0@nixpkgs.nixlore.dev>
In-Reply-To: <291432@nixpkgs.nixlore.dev>
References: <291432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291432/commits/2fc88b8c3ac000332ea547f36afd28b226fd518e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/web-servers/traefik.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index c5017adf7669..9a441469fd11 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -1,8 +1,8 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
+  inherit (lib) mkDefault mkEnableOption mkIf mkOption mkPackageOption literalExpression types;
+
   cfg = config.services.traefik;
 
   configFormat = pkgs.formats.toml {};
