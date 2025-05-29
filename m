From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/thelounge: fix eval by disabling theme test
Date: Thu, 29 May 2025 23:42:25 +0000
Message-ID: <412199.patch.1fe7cd22a9c1@nixpkgs.nixlore.dev>
In-Reply-To: <412199@nixpkgs.nixlore.dev>
References: <412199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412199/commits/1fe7cd22a9c10d2d7a143a3ae39bde2a932bbe90
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we don't package thelounge themes anymore
---
 nixos/tests/thelounge.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/thelounge.nix b/nixos/tests/thelounge.nix
index 5214d10739ba..92b3fa848058 100644
--- a/nixos/tests/thelounge.nix
+++ b/nixos/tests/thelounge.nix
@@ -7,7 +7,8 @@ import ./make-test-python.nix {
       {
         services.thelounge = {
           enable = true;
-          plugins = [ pkgs.theLoungePlugins.themes.solarized ];
+          # nodePackages.thelounge-theme-* has been removed
+          # plugins = [ pkgs.theLoungePlugins.themes.solarized ];
         };
       };
 
@@ -28,7 +29,7 @@ import ./make-test-python.nix {
       machine.wait_for_unit("thelounge.service")
       machine.wait_for_open_port(9000)
 
-    private.wait_until_succeeds("journalctl -u thelounge.service | grep thelounge-theme-solarized")
+    # private.wait_until_succeeds("journalctl -u thelounge.service | grep thelounge-theme-solarized")
     private.wait_until_succeeds("journalctl -u thelounge.service | grep 'in private mode'")
     public.wait_until_succeeds("journalctl -u thelounge.service | grep 'in public mode'")
   '';
