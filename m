From: "Louis Dalibard" <louis.dalibard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packet: add programs entry for enabling nautilus integration
Date: Sat, 14 Jun 2025 14:42:50 +0000
Message-ID: <416710.patch.578f52cc33e8@nixpkgs.nixlore.dev>
In-Reply-To: <416710@nixpkgs.nixlore.dev>
References: <416710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416710/commits/578f52cc33e8910904874dc36f0dcdadd993ead4
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  2 ++
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/packet.nix    | 22 ++++++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/packet.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 00ccb78c3f5a..656d306c4571 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -51,3 +51,5 @@
 - `neovim`: Added support for the `vim.o.exrc` option, the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.
 
   See the neovim help page [`:help startup`](https://neovim.io/doc/user/starting.html#startup) for more information, as well as [the nixpkgs neovim wrapper documentation](#neovim-custom-configuration).
+
+- `packet`: Added an programs entry for enabling nautilus integration for packet, a Quick Share client for Linux.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fec4eda45b8b..ec0250fb7131 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -281,6 +281,7 @@
   ./programs/oddjobd.nix
   ./programs/opengamepadui.nix
   ./programs/openvpn3.nix
+  ./programs/packet.nix
   ./programs/partition-manager.nix
   ./programs/pay-respects.nix
   ./programs/plotinus.nix
diff --git a/nixos/modules/programs/packet.nix b/nixos/modules/programs/packet.nix
new file mode 100644
index 000000000000..d8045ee4befb
--- /dev/null
+++ b/nixos/modules/programs/packet.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.programs.packet;
+in
+{
+  options = {
+    programs.packet.enable = lib.mkEnableOption "the Packet Quick Share client for Linux";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.packet
+      pkgs.nautilus-python
+    ];
+    environment.pathsToLink = [ "/share/nautilus-python/extensions" ];
+  };
+}
