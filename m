From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/profiles/base: enable bcachefs with kernel >= 6.7
Date: Tue, 03 Dec 2024 14:02:07 +0000
Message-ID: <361461.patch.ea200a2e4ffb@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461/commits/ea200a2e4ffbb9d45bbc08cc08785a92904edb08
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 nixos/modules/profiles/base.nix                   | 8 +++++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 33ddeb022e95..624c7d2bdc30 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -44,6 +44,8 @@
 
 - The `intel` video driver for X.org (from the xf86-video-intel package) which was previously removed because it was non-functional has been fixed and the driver has been re-introduced.
 
+- `bcachefs` is now enabled in the installation media when kernel is at least 6.7.
+
 - The Mattermost module ({option}`services.mattermost`) and packages (`mattermost` and `mmctl`) have been substantially updated:
   - {option}`services.mattermost.preferNixConfig` now defaults to true if you advance {option}`system.stateVersion` to 25.05. This means that if you have {option}`services.mattermost.mutableConfig` set, NixOS will override your settings to those that you define in the module. It is recommended to leave this at the default, even if you used a mutable config before, because it will ensure that your Mattermost data directories are correct. If you moved your data directories, you may want to review the module changes before upgrading.
   - Mattermost telemetry reporting is now disabled by default, though security update notifications are enabled. Look at {option}`services.mattermost.telemetry` for options to control this behavior.
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index ba05c31393c0..d7ae52c00605 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -45,7 +45,10 @@
     # Some compression/archiver tools.
     pkgs.unzip
     pkgs.zip
-  ];
+  ] ++
+  # Upstream bug?
+  # https://github.com/koverstreet/bcachefs-tools/issues/276
+  lib.optional (config.boot.supportedFilesystems.bcachefs or false) pkgs.keyutils;
 
   # Include support for various filesystems and tools to create / manipulate them.
   boot.supportedFilesystems = lib.mkMerge [
@@ -57,6 +60,9 @@
       "vfat"
       "xfs"
     ]
+    (lib.mkIf (config.boot.kernelPackages.kernel.kernelAtLeast "6.7") {
+      bcachefs = lib.mkDefault true;
+    })
     (lib.mkIf (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) {
       zfs = lib.mkDefault true;
     })
