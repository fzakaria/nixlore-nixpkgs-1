From: "David Thievon" <pkfan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/backlight-control-rs: init backlight-control-rs
Date: Sun, 01 Dec 2024 17:31:36 +0000
Message-ID: <360810.patch.33e4f0f62134@nixpkgs.nixlore.dev>
In-Reply-To: <360810@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810/commits/33e4f0f62134bcb1069ec6b03655ceb0cf3a6bf2
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modules makes it easier for users of backlight-control-rs to setup
the udev rules needed for changing the permissions. This is very
similar to how light handles this.

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 .../modules/programs/backlight-control-rs.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/backlight-control-rs.nix

diff --git a/nixos/modules/programs/backlight-control-rs.nix b/nixos/modules/programs/backlight-control-rs.nix
new file mode 100644
index 000000000000..e8a66df197c4
--- /dev/null
+++ b/nixos/modules/programs/backlight-control-rs.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.backlight-control-rs;
+in
+{
+  options = {
+    programs.backlight-control-rs = {
+      enable = lib.mkEnableOption ''
+        backlight-control-rs, and add udev rules granting access to members of the "video" group.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.backlight-control-rs ];
+    services.udev.packages = [ pkgs.backlight-control-rs ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ dod-101 ];
+}
