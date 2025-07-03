From: "yzhou216" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ente-auth: init
Date: Thu, 03 Jul 2025 00:30:14 +0000
Message-ID: <421940.patch.7fa501624862@nixpkgs.nixlore.dev>
In-Reply-To: <421940@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940/commits/7fa501624862f03bc4ba21bffd92f4492184377a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ente-auth.nix          | 24 +++++++++++++++++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/ente-auth.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f30935952c8a..8b14848bf1f0 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -28,6 +28,8 @@
 
 - [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as [programs.dsearch](#opt-programs.dsearch.enable).
 
+- [Ente Auth](https://ente.io/auth/), an open source 2FA authenticator, with end-to-end encrypted backups. Available as [programs.ente-auth](#opt-programs.ente-auth.enable).
+
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ed876450bac2..10823b360fa8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -204,6 +204,7 @@
   ./programs/dsearch.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
+  ./programs/ente-auth.nix
   ./programs/environment.nix
   ./programs/envision.nix
   ./programs/evince.nix
diff --git a/nixos/modules/programs/ente-auth.nix b/nixos/modules/programs/ente-auth.nix
new file mode 100644
index 000000000000..1b676868b7d4
--- /dev/null
+++ b/nixos/modules/programs/ente-auth.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.ente-auth;
+in
+{
+  options.programs.ente-auth = {
+    enable = lib.mkEnableOption "Ente Auth";
+    package = lib.mkPackageOption pkgs "ente-auth" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.gnome.gnome-keyring.enable = lib.mkIf (
+      !config.services.desktopManager.plasma6.enable
+    ) true;
+  };
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
