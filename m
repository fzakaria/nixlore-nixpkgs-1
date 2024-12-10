From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/44] fix merge conflict
Date: Tue, 10 Dec 2024 14:18:45 +0000
Message-ID: <363935.patch.7ec0c1e398bf@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/7ec0c1e398bf31a8549c7e8da2d6acda580a7c9c
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix     | 19 +------------------
 pkgs/build-support/vm/default.nix |  2 +-
 2 files changed, 2 insertions(+), 19 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 38ae98eb9c6b..a4901cc2ec76 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -647,24 +647,7 @@ let
 
   buildImage = pkgs.vmTools.runInLinuxVM (
 
-    # crossPkgs.runCommand name {
-    #   preVM = prepareImage + lib.optionalString touchEFIVars createEFIVars;
-    #   buildInputs = with pkgs; [ util-linux e2fsprogs dosfstools ];
-    #   postVM = moveOrConvertImage + createHydraBuildProducts + postVM;
-    #   QEMU_OPTS =
-    #     lib.concatStringsSep " " (lib.optional useEFIBoot "-drive if=pflash,format=raw,unit=0,readonly=on,file=${efiFirmware}"
-    #     ++ lib.optionals touchEFIVars [
-    #       "-drive if=pflash,format=raw,unit=1,file=$efiVars"
-    #     ] ++ lib.optionals (OVMF.systemManagementModeRequired or false) [
-    #       "-machine" "q35,smm=on"
-    #       "-global" "driver=cfi.pflash01,property=secure,value=on"
-    #     ]
-    #   );
-    #   inherit memSize;
-    # } ''
-    #   export PATH=${binPath}:$PATH
-
-    pkgs.runCommand name
+    crossPkgs.runCommand name
       {
         preVM = prepareImage + lib.optionalString touchEFIVars createEFIVars;
         buildInputs = with pkgs; [
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 09b6f374485b..e753db7ca79b 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -284,7 +284,7 @@ rec {
     ''${diskImage:+diskImage=$diskImage}
     ${buildPackages.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-store.sock --sandbox none --shared-dir "${storeDir}" &
     ${buildPackages.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-xchg.sock --sandbox none --shared-dir xchg &
-
+    
     ${qemuCommand}
     EOF
 
