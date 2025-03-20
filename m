From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos/systemd: include sshd in PATH if openssh is enabled
Date: Thu, 20 Mar 2025 20:36:35 +0000
Message-ID: <391655.patch.aab69d7f19b3@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/aab69d7f19b3caf747c2ee3d8a32effae05a795c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables systemd-ssh-generator to find the sshd binary.
---
 nixos/modules/system/boot/systemd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 7ae06b509a50..e80164da2b11 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -628,7 +628,12 @@ in
       systemd.managerEnvironment = {
         # Doesn't contain systemd itself - everything works so it seems to use the compiled-in value for its tools
         # util-linux is needed for the main fsck utility wrapping the fs-specific ones
-        PATH = lib.makeBinPath (config.system.fsPackages ++ [cfg.package.util-linux]);
+        PATH = lib.makeBinPath (
+          config.system.fsPackages
+          ++ [cfg.package.util-linux]
+          # systemd-ssh-generator needs sshd in PATH
+          ++ lib.optional config.services.openssh.enable config.services.openssh.package
+        );
         LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
         TZDIR = "/etc/zoneinfo";
         # If SYSTEMD_UNIT_PATH ends with an empty component (":"), the usual unit load path will be appended to the contents of the variable
