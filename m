From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: extend Hyper-V support on aarch64 platform
Date: Sun, 03 Nov 2024 09:03:40 +0000
Message-ID: <353298.patch.a221e12ac291@nixpkgs.nixlore.dev>
In-Reply-To: <353298@nixpkgs.nixlore.dev>
References: <353298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353298/commits/a221e12ac291e252f379817e5d6b4c44b887944c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap nixos images on Azure Hyper-V aarch64 machine require
"hv_storvsc" module. Tested on Azure b2pts node.
---
 nixos/modules/profiles/all-hardware.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 970b76cfbfdf..980c7e5b4584 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -51,12 +51,13 @@ in
 
       # VMware support.
       "mptspi" "vmxnet3" "vsock"
-    ] ++ lib.optional platform.isx86 "vmw_balloon"
-    ++ lib.optionals (pkgs.stdenv.hostPlatform.isi686 || pkgs.stdenv.hostPlatform.isx86_64) [
-      "vmw_vmci" "vmwgfx" "vmw_vsock_vmci_transport"
 
       # Hyper-V support.
       "hv_storvsc"
+
+    ] ++ lib.optional platform.isx86 "vmw_balloon"
+    ++ lib.optionals (pkgs.stdenv.hostPlatform.isi686 || pkgs.stdenv.hostPlatform.isx86_64) [
+      "vmw_vmci" "vmwgfx" "vmw_vsock_vmci_transport"
     ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
       # Allwinner support
       # Required for early KMS
