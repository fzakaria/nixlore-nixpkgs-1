From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amdvlk: `hardware.amdgpu.amdvlk` -> `hardware.amdvlk`
Date: Thu, 13 Jun 2024 12:17:02 +0000
Message-ID: <319555.patch.a25aac3f8e30@nixpkgs.nixlore.dev>
In-Reply-To: <319555@nixpkgs.nixlore.dev>
References: <319555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319555/commits/a25aac3f8e302e3bdb0d4bb7b21b7e890927dbc5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid option collisions with the nixos-hardware options.
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 +-
 nixos/modules/services/hardware/amdvlk.nix        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 7777df071b18..a4da1040c5ff 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -4,7 +4,7 @@
 
 ## Highlights {#sec-release-24.11-highlights}
 
-- [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source Vulkan driver, is now available to be configured as `hardware.amdgpu.amdvlk` option.
+- [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source Vulkan driver, is now available as [hardware.amdvlk](options.html#opt-hardware.amdvlk.enable).
   This also allows configuring runtime settings of AMDVLK and enabling experimental features.
 
 ## New Services {#sec-release-24.11-new-services}
diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
index 20879f2f21b4..b4594cad9f37 100644
--- a/nixos/modules/services/hardware/amdvlk.nix
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -1,9 +1,9 @@
 { config, lib, pkgs, ... }:
 
 let
-  cfg = config.hardware.amdgpu.amdvlk;
+  cfg = config.hardware.amdvlk;
 in {
-  options.hardware.amdgpu.amdvlk = {
+  options.hardware.amdvlk = {
     enable = lib.mkEnableOption "AMDVLK Vulkan driver";
 
     package = lib.mkPackageOption pkgs "amdvlk" { };
