From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release{,-combined}: drop the VirtualBox OVA
Date: Thu, 31 Oct 2024 13:38:18 +0000
Message-ID: <352603.patch.c0aaeb7ff3e0@nixpkgs.nixlore.dev>
In-Reply-To: <352603@nixpkgs.nixlore.dev>
References: <352603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352603/commits/c0aaeb7ff3e0a707e4fd966c1c121cb8f4c6f97b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installing-virtualbox-guest.section.md        |  6 ++----
 nixos/release-combined.nix                        |  1 -
 nixos/release.nix                                 | 15 ---------------
 3 files changed, 2 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
index 415119bd8c89..a887a923e57f 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
@@ -1,10 +1,8 @@
 # Installing in a VirtualBox guest {#sec-installing-virtualbox-guest}
 
 Installing NixOS into a VirtualBox guest is convenient for users who
-want to try NixOS without installing it on bare metal. If you want to
-use a pre-made VirtualBox appliance, it is available at [the downloads
-page](https://nixos.org/download/#nixos-virtualbox). If you want to set
-up a VirtualBox guest manually, follow these instructions:
+want to try NixOS without installing it on bare metal. If you want to set
+up a VirtualBox guest, follow these instructions:
 
 1.  Add a New Machine in VirtualBox with OS Type "Linux / Other Linux"
 
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 0724d51b1971..06403e0fe81e 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -53,7 +53,6 @@ in rec {
         (onFullSupported "nixos.iso_plasma6")
         (onFullSupported "nixos.iso_gnome")
         (onFullSupported "nixos.manual")
-        (onSystems ["x86_64-linux"] "nixos.ova")
         (onSystems ["aarch64-linux"] "nixos.sd_image")
         (onFullSupported "nixos.tests.acme")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.biosCdrom")
diff --git a/nixos/release.nix b/nixos/release.nix
index 797a07ec575e..67fb96740007 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -230,21 +230,6 @@ in rec {
     inherit system;
   });
 
-  # A bootable VirtualBox virtual appliance as an OVA file (i.e. packaged OVF).
-  ova = forMatchingSystems [ "x86_64-linux" ] (system:
-
-    with import ./.. { inherit system; };
-
-    hydraJob ((import lib/eval-config.nix {
-      inherit system;
-      modules =
-        [ versionModule
-          ./modules/installer/virtualbox-demo.nix
-        ];
-    }).config.system.build.virtualBoxOVA)
-
-  );
-
   # KVM image for proxmox in VMA format
   proxmoxImage = forMatchingSystems [ "x86_64-linux" ] (system:
     with import ./.. { inherit system; };
