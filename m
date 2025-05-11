From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test/installer: make sure we can build the nixos udev rules
Date: Sun, 11 May 2025 22:39:05 +0000
Message-ID: <406284.patch.b7fe0a1c0c0a@nixpkgs.nixlore.dev>
In-Reply-To: <406284@nixpkgs.nixlore.dev>
References: <406284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406284/commits/b7fe0a1c0c0ab6023a119946a303813fb7ee2978
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 5 ++++-
 nixos/tests/installer.nix                | 7 ++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index b122c1f65807..0d5a001c0e59 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -57,7 +57,10 @@ let
         packages = lib.unique (map toString udevPackages);
 
         nativeBuildInputs = [
-          pkgs.systemdMinimal
+          # We only include the out output here to avoid needing to include all
+          # other outputs in the installer tests as well
+          # We only need the udevadm command anyway
+          pkgs.systemdMinimal.out
         ];
       }
       ''
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f6dcd1951a13..f089e0074085 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -681,7 +681,7 @@ let
         {
           # The configuration of the system used to run "nixos-install".
           installer =
-            { config, ... }:
+            { config, pkgs, ... }:
             {
               imports = [
                 commonConfig
@@ -740,6 +740,11 @@ let
                   xorg.lndir
                   shellcheck-minimal
 
+                  # Only the out output is included here, which is what is
+                  # required to build the NixOS udev rules
+                  # See the comment in services/hardware/udev.nix
+                  systemdMinimal.out
+
                   # add curl so that rather than seeing the test attempt to download
                   # curl's tarball, we see what it's trying to download
                   curl
