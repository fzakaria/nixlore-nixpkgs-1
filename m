From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Address review feedback: Attempt to fix wonky indentation
Date: Thu, 28 Nov 2024 02:46:06 +0000
Message-ID: <359724.patch.878be9c20b28@nixpkgs.nixlore.dev>
In-Reply-To: <359724@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724/commits/878be9c20b2876cc364534dead058c09a46225a7
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix                | 3 ++-
 nixos/modules/services/hardware/udev.nix | 7 +++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index fdf5525c5385..b8848f56a6c0 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -579,7 +579,8 @@ in rec {
       '' else "")
        + optionalString (def ? stopIfChanged && !def.stopIfChanged) ''
          X-StopIfChanged=false
-       '' + optionalString (def ? notSocketActivated && def.notSocketActivated) ''
+      ''
+       + optionalString (def ? notSocketActivated && def.notSocketActivated) ''
          X-NotSocketActivated=true
       '' + attrsToSection def.serviceConfig);
     };
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 1ea001fcc26a..f46c845c0848 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -434,10 +434,9 @@ in
     '';
 
     systemd.services.systemd-udevd = {
-        restartTriggers = [ config.environment.etc."udev/rules.d".source ];
-        notSocketActivated = true;
-      };
-
+      restartTriggers = [ config.environment.etc."udev/rules.d".source ];
+      notSocketActivated = true;
+    };
   };
 
   imports = [
