From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/pantheon: Pgrep io.elementary.files.xdg-desktop-portal
Date: Fri, 07 Feb 2025 12:40:48 +0000
Message-ID: <380077.patch.52c912847694@nixpkgs.nixlore.dev>
In-Reply-To: <380077@nixpkgs.nixlore.dev>
References: <380077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380077/commits/52c912847694c4847af2593b89e39a2c5630a2bc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this is less flaky.
---
 nixos/tests/pantheon-wayland.nix | 3 +--
 nixos/tests/pantheon.nix         | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/pantheon-wayland.nix b/nixos/tests/pantheon-wayland.nix
index 2a99c6cb1272..74bc57eae78c 100644
--- a/nixos/tests/pantheon-wayland.nix
+++ b/nixos/tests/pantheon-wayland.nix
@@ -69,8 +69,7 @@ import ./make-test-python.nix (
             # https://github.com/elementary/gala/pull/2140
             for i in ["gala", "io.elementary.wingpanel", "io.elementary.dock", "gsd-media-keys", "gsd-xsettings", "io.elementary.desktop.agent-polkit"]:
                 machine.wait_until_succeeds(f"pgrep -f {i}")
-            for i in ["io.elementary.files.xdg-desktop-portal.service"]:
-                machine.wait_for_unit(i, "${user.name}")
+            machine.wait_until_succeeds("pgrep -xf ${pkgs.pantheon.elementary-files}/libexec/io.elementary.files.xdg-desktop-portal")
 
         with subtest("Check if various environment variables are set"):
             cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf ${pkgs.pantheon.gala}/bin/gala)/environ"
diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 7a19d6432fb0..b29c6ca6ce8b 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -60,8 +60,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
             machine.wait_until_succeeds(f"pgrep -f {i}")
         for i in ["gala", "io.elementary.wingpanel", "io.elementary.dock"]:
             machine.wait_for_window(i)
-        for i in ["io.elementary.files.xdg-desktop-portal.service"]:
-            machine.wait_for_unit(i, "${user.name}")
+        machine.wait_until_succeeds("pgrep -xf ${pkgs.pantheon.elementary-files}/libexec/io.elementary.files.xdg-desktop-portal")
 
     with subtest("Check if various environment variables are set"):
         cmd = "xargs --null --max-args=1 echo < /proc/$(pgrep -xf ${pkgs.pantheon.gala}/bin/gala)/environ"
