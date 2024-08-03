From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/podman: use given package for dockerCompat"
Date: Sat, 03 Aug 2024 17:26:35 +0000
Message-ID: <332032.patch.55c92ceb45b7@nixpkgs.nixlore.dev>
In-Reply-To: <332032@nixpkgs.nixlore.dev>
References: <332032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332032/commits/55c92ceb45b74c8d6d818125c3eb19d03d6a4830
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit df74ebcabb0252fa5e0a8a5d803d1e9d042ad3fb, which breaks
eval when Podman is enabled due to infinite recursion [0] [1].

I take full responsibility for merging this without looking too closely
nor running the NixOS test.

[0]: https://github.com/NixOS/nixpkgs/commit/df74ebcabb0252fa5e0a8a5d803d1e9d042ad3fb#commitcomment-145003824
[1]: https://github.com/NixOS/nixpkgs/pull/267321#issuecomment-2267076978
---
 nixos/modules/virtualisation/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 084981e04bbb..d0f4ac7f66da 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -5,7 +5,7 @@ let
 
   inherit (lib) mkOption types;
 
-  podmanPackage = (cfg.package.override {
+  podmanPackage = (pkgs.podman.override {
     extraPackages = cfg.extraPackages
       # setuid shadow
       ++ [ "/run/wrappers" ]
