From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/udev: verify udev rules using udevadm"
Date: Fri, 09 May 2025 21:57:49 +0000
Message-ID: <405717.patch.5d69558f0de6@nixpkgs.nixlore.dev>
In-Reply-To: <405717@nixpkgs.nixlore.dev>
References: <405717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405717/commits/5d69558f0de61336e028a5f117e8d9ea65133b59
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index b122c1f65807..1284dc86f0a7 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -55,10 +55,6 @@ let
         preferLocalBuild = true;
         allowSubstitutes = false;
         packages = lib.unique (map toString udevPackages);
-
-        nativeBuildInputs = [
-          pkgs.systemdMinimal
-        ];
       }
       ''
         mkdir -p $out
@@ -151,11 +147,6 @@ let
           exit 1
         fi
 
-        # Verify all the udev rules
-        echo "Verifying udev rules using udevadm verify..."
-        udevadm verify --resolve-names=never --no-style $out
-        echo "OK"
-
         # If auto-configuration is disabled, then remove
         # udev's 80-drivers.rules file, which contains rules for
         # automatically calling modprobe.
