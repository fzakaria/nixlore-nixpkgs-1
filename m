From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] Ensure both testing and production uses of iPXE/netboot permit setting admin service vars for dynamic configuration
Date: Mon, 05 Aug 2024 04:07:29 +0000
Message-ID: <332392.patch.b13c8f1ee32d@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/b13c8f1ee32d2bb3d2bf7af49d197cc504c1ff95
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                          |  2 +-
 systems/custom-formats/netboot.nix | 25 ++++++++++++++++++++-----
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/README.md b/README.md
index 03e272bc968a..f93a7e950953 100644
--- a/README.md
+++ b/README.md
@@ -13,7 +13,7 @@ You must have the nix package installed for this build to work.
 make clean netboot
 cd result
 python3 -m http.server&
-qemu-system-x86_64 -enable-kvm -m 4G -cpu core2duo -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
+qemu-system-x86_64 -enable-kvm -m 4G -cpu core2duo -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe_test_entrypoint" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 7f62e2c78e85..08b4c413ed65 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -9,22 +9,37 @@
       mkdir $out
       cp ${config.system.build.kernel}/${config.system.boot.loader.kernelFile} $out/kernel
       cp ${config.system.build.netbootRamdisk}/initrd $out/initrd
+      cp ${config.system.build.ipxe_test_entrypoint_script} $out/ipxe_test_entrypoint
       cp ${config.system.build.ipxe_script} $out/ipxe
       echo "init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}" > $out/cmdline
 
       nuke-refs $out/kernel
     '';
-    xnode_version = "0";
-    xnode_uuid = "d9be30bf-1501-446d-8815-23fcb37a375c"; # XU Controller inserts these already
-    xnode_access_token = "RQ7YYfRP2J8BNkNDDQu5Kp8oLC1ajZMNLDtRYxLX8ylhFeImgq1RLvzp6FYOqa1B";
+
+    ipxe_test_entrypoint_script = pkgs.writeTextFile {
+      executable = false;
+      name = "ipxe_test_entrypoint";
+
+      text = ''
+        #!ipxe
+        set xnode_version 0
+        set xnode_uuid d9be30bf-1501-446d-8815-23fcb37a375c
+        set xnode_access_token RQ7YYfRP2J8BNkNDDQu5Kp8oLC1ajZMNLDtRYxLX8ylhFeImgq1RLvzp6FYOqa1B
+        chain http://127.0.0.1:8000/ipxe
+      '';
+    };
+
     ipxe_script = pkgs.writeTextFile {
       executable = false;
       name = "ipxe";
 
       text = ''
         #!ipxe
-        # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
-        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} -- XNODE_VERSION=${xnode_version} XNODE_UUID=${xnode_uuid} XNODE_ACCESS_TOKEN=${xnode_access_token}
+        # Admin Service Expects the following to be set for initialisation in the chainloading iPXE script:
+        #   - xnode_version
+        #   - xnode_uuid
+        #   - xnode_access_token
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} -- XNODE_VERSION=''${xnode_version} XNODE_UUID=''${xnode_uuid} XNODE_ACCESS_TOKEN=''${xnode_access_token}
         initrd http://127.0.0.1:8000/initrd
         boot
       '';
