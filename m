From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] extest: refactor to use mkEnableOption
Date: Sat, 25 Nov 2023 12:53:05 +0000
Message-ID: <269881.patch.4250fe63b8ed@nixpkgs.nixlore.dev>
In-Reply-To: <269881@nixpkgs.nixlore.dev>
References: <269881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269881/commits/4250fe63b8edb7db16eca4ea1dce7af1a62ae325
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index a52dfca67e1c..d6e2a82af100 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -117,14 +117,10 @@ in {
       };
     };
 
-    extest.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = lib.mdDoc ''
-        Load the extest library into Steam, to translate X11 input events to
-        uinput events (e.g. for using Steam Input on Wayland)
-      '';
-    };
+    extest.enable = mkEnableOption (lib.mdDoc ''
+      Load the extest library into Steam, to translate X11 input events to
+      uinput events (e.g. for using Steam Input on Wayland)
+    '');
   };
 
   config = mkIf cfg.enable {
