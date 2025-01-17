From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/installer: don't ship channel if there's nixpkgs via flake registry
Date: Fri, 17 Jan 2025 04:33:47 +0000
Message-ID: <374460.patch.88462d5ffd85@nixpkgs.nixlore.dev>
In-Reply-To: <374460@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460/commits/88462d5ffd852bedc33821de6de0c106c5dae51d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @tpwrules on #292465. This fixes the ISO build to not
bloat it with two nixpkgs if there is already a nixpkgs via flakes.
---
 nixos/modules/installer/cd-dvd/channel.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index e5fa5db420be..3ebb23b3e28e 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -42,12 +42,15 @@ in
   options.system.installer.channel.enable =
     (lib.mkEnableOption "bundling NixOS/Nixpkgs channel in the installer")
     // {
-      default = true;
+      # Don't ship a channel if we are already providing nixpkgs through the
+      # flake registry
+      default = config.nixpkgs.flake.source == null;
     };
   config = lib.mkIf config.system.installer.channel.enable {
     # Pin the nixpkgs flake in the installer to our cleaned up nixpkgs source.
     # FIXME: this might be surprising and is really only needed for offline installations,
     # see discussion in https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1336289021
+    # N.B. also hits https://github.com/NixOS/nix/issues/7075
     nix.registry.nixpkgs.to = {
       type = "path";
       path = "${channelSources}/nixos";
