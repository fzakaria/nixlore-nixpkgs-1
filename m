From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Minimalise custom format to prevent unneccessary service startups/code bloat, etc.
Date: Mon, 05 Aug 2024 04:07:06 +0000
Message-ID: <332392.patch.0a2d3d99cbb2@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/0a2d3d99cbb2ead52c5d0bec192ca2e4c009aa78
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/custom-formats/kexec.nix | 29 -----------------------------
 1 file changed, 29 deletions(-)

diff --git a/systems/custom-formats/kexec.nix b/systems/custom-formats/kexec.nix
index 3c3812354661..36452e156028 100644
--- a/systems/custom-formats/kexec.nix
+++ b/systems/custom-formats/kexec.nix
@@ -43,30 +43,6 @@ in {
       contents = [];
     });
 
-    kexec_tarball_self_extract_script = pkgs.writeTextFile {
-      executable = true;
-      name = "kexec-nixos";
-      text = ''
-        #!/bin/sh
-        set -eu
-        ARCHIVE=`awk '/^__ARCHIVE_BELOW__/ { print NR + 1; exit 0; }' $0`
-
-        tail -n+$ARCHIVE $0 | tar xJ -C /
-        /kexec_nixos
-
-        exit 1
-
-        __ARCHIVE_BELOW__
-      '';
-    };
-
-    kexec_bundle = pkgs.runCommand "kexec_bundle" {} ''
-      cat \
-        ${kexec_tarball_self_extract_script} \
-        ${config.system.build.kexec_tarball}/tarball/nixos-system-${config.system.build.kexec_tarball.system}.tar.xz \
-        > $out
-      chmod +x $out
-    '';
   };
 
   boot.loader.grub.enable = lib.mkForce false;
@@ -76,14 +52,9 @@ in {
     "panic=30"
     "boot.panic_on_fail" # reboot the machine upon fatal boot issues
   ];
-  systemd.services.sshd.wantedBy = lib.mkForce ["multi-user.target"];
   networking.hostName = lib.mkDefault "kexec";
 
   formatAttr = "kexec_tarball";
   fileExtension = ".tar.xz";
 
-  boot.initrd.postMountCommands = ''
-    mkdir -p /mnt-root/root/.ssh/
-    cp /authorized_keys /mnt-root/root/.ssh/
-  '';
 }
