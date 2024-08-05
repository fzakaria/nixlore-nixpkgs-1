From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] For testing, recursive and stub DNS may not be configured in the local iPXE environment.
Date: Mon, 05 Aug 2024 04:06:38 +0000
Message-ID: <332392.patch.03872336555a@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/03872336555a99fbf8b98670ebd201dc19b33159
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                         | 2 +-
 packages/image/format/netboot.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/README.md b/README.md
index 04f86c5ccb61..6fad9d97e434 100644
--- a/README.md
+++ b/README.md
@@ -13,7 +13,7 @@ You must have the nix package installed for this build to work.
 $ make clean netboot
 $ cd result
 $ python3 -m http.server&
-$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://localhost:8000/ipxe" -net nic -msg timestamp=on
+$ qemu-system-x86_64 -enable-kvm -m 2G -cpu 2 -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/packages/image/format/netboot.nix b/packages/image/format/netboot.nix
index a68a426648e2..352407e1631d 100644
--- a/packages/image/format/netboot.nix
+++ b/packages/image/format/netboot.nix
@@ -21,8 +21,8 @@
       text = ''
         #!ipxe
         # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
-        kernel http://localhost:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
-        initrd http://localhost:8000/initrd
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+        initrd http://127.0.0.1:8000/initrd
         boot
       '';
     };
