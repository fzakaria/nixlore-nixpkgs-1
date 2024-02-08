From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildLinux: take `installTargets` as an input
Date: Thu, 08 Feb 2024 03:51:42 +0000
Message-ID: <287122.patch.7bd073b18ae3@nixpkgs.nixlore.dev>
In-Reply-To: <287122@nixpkgs.nixlore.dev>
References: <287122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287122/commits/7bd073b18ae30c5df7f0da559afbc8081d9e33ae
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, this may be needed for some legacy software or
to simplify further refactors.

Prefer KBUILD_IMAGE and kernelTarget.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index baf0231f13e1..25fc4ee6f48a 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -31,6 +31,16 @@ in lib.makeOverridable ({
   src,
   # a list of { name=..., patch=..., extraConfig=...} patches
   kernelPatches ? [],
+  # KBUILD_IMAGE
+  kernelTarget ? null,
+  # a list of install targets, e.g. :
+  # - uinstall for uImage, U-Boot wrapped image
+  # - zinstall for zImage, self-extracting images
+  # - install, the generic binary image
+  # those targets are legacy and are present
+  # only for compatibility with old kernels or MIPS for now.
+  # prefer KBUILD_IMAGE instead.
+  installTargets ? [],
   # The kernel .config file
   configfile,
   # Manually specified nixexpr representing the config
@@ -267,12 +277,7 @@ let
       '';
 
       # Some image types need special install targets (e.g. uImage is installed with make uinstall)
-      installTargets = [
-        (kernelConf.installTarget or (
-          /**/ if kernelConf.target == "uImage" then "uinstall"
-          else if kernelConf.target == "zImage" || kernelConf.target == "Image.gz" then "zinstall"
-          else "install"))
-      ];
+      installTargets = if installTargets == [ ] then [ "install" ] else installTargets;
 
       postInstall = optionalString isModular ''
         mkdir -p $dev
