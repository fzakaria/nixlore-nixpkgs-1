From: "Chris Maniewski" <code@chmanie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/podman: use given package for dockerCompat
Date: Mon, 13 Nov 2023 22:51:04 +0000
Message-ID: <267321.patch.8db78126318e@nixpkgs.nixlore.dev>
In-Reply-To: <267321@nixpkgs.nixlore.dev>
References: <267321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267321/commits/8db78126318e9c4468ebc4e14db821ae1860993f
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defining a package that isn't the default results in podman-compat linking to a different version of podman (always the default one). This PR changes the behavior so that the given alternative package is used for the dockerCompat option as well. This could technically break things for people who rely on this quirk, albeit the previous behavior is probably not what one would expect.

Co-authored-by: Winter <winter@winter.cafe>
---
 nixos/modules/virtualisation/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index deb0b4d2c5bd..535355897ef2 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -5,7 +5,7 @@ let
 
   inherit (lib) mkOption types;
 
-  podmanPackage = (pkgs.podman.override {
+  podmanPackage = (cfg.package.override {
     extraPackages = cfg.extraPackages
       # setuid shadow
       ++ [ "/run/wrappers" ]
