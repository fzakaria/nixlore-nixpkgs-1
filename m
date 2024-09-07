From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/mate-wayland: Disable flaky OCR test
Date: Sat, 07 Sep 2024 08:42:35 +0000
Message-ID: <340274.patch.edd38d460c9d@nixpkgs.nixlore.dev>
In-Reply-To: <340274@nixpkgs.nixlore.dev>
References: <340274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340274/commits/edd38d460c9df13f68ce01dacd5547223898d366
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting the test helps though. The text is probably too small in size?
---
 nixos/tests/mate-wayland.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/mate-wayland.nix b/nixos/tests/mate-wayland.nix
index 563f735c803a..73f94ababc49 100644
--- a/nixos/tests/mate-wayland.nix
+++ b/nixos/tests/mate-wayland.nix
@@ -39,7 +39,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       with subtest("Check if MATE session components actually start"):
           for i in ["wayfire", "mate-panel", "mate-wayland.sh", "mate-wayland-components.sh"]:
               machine.wait_until_succeeds(f"pgrep -f {i}")
-          machine.wait_for_text('(Applications|Places|System)')
           # It is expected that this applet doesn't work in Wayland
           machine.wait_for_text('WorkspaceSwitcherApplet')
 
