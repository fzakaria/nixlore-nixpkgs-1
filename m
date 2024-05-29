From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: remove brightbox image builder
Date: Wed, 29 May 2024 09:45:08 +0000
Message-ID: <315576.patch.c1f95412f45e@nixpkgs.nixlore.dev>
In-Reply-To: <315576@nixpkgs.nixlore.dev>
References: <315576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315576/commits/c1f95412f45e3bdaf4523afb7c187f0aa17284b3
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a custom builder that's not been touched for 6 years
and doesn't actually build at all due to seemingly some kind of udev
behaviour change. It reimplements a bunch of NixOS reinstallation logic
that seems to be quite outdated, and it certainly isn't CI'd.

Failure log:

```
WARNING: Image format was not specified for '/nix/store/m5y88697kxiqdd4vwa660zlp2m023v3a-brightbox-image/nixos-image-24.05pre-git-x86_64-linux.ra>
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
SeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)

iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0CF0+1EF30CF0 CA00
Press Ctrl-B to configure iPXE (PCI 00:03.0)...^M

Booting from ROM...
Probing EDD (edd=off to disable)... oloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/2y16j5gvy0d552alr25x4pyvqr970abk-vm-run-stage2)
Model: Virtio Block Device (virtblk)
Disk /dev/vda: 21.5GB
Sector size (logical/physical): 512B/512B
Partition Table: msdos
Disk Flags:
^M
Number  Start   End     Size    Type     File system  Flags
 1      1049kB  20.0GB  20.0GB  primary
^M
mknod: /dev/vda1: File exists
[    1.674243] reboot: Power down
```

I considered deleting the mknod thing that is broken, which led to this
result on a trivial config that doesn't enable anything in particular:

```
brightbox-image> WARNING: Image format was not specified for '/nix/store/abgv82r78j3paph6ifcxsmshsx9lrfzv-brightbox-image/nixos-image-24.05pre-gi.
brightbox-image>          Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
brightbox-image>          Specify the 'raw' format explicitly to remove the restrictions.
brightbox-image> cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
brightbox-image> iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0CF0+1EF30CF0 CA00
brightbox-image> Booting from ROM...
brightbox-image> Probing EDD (edd=off to disable)... ocloading kernel modules...
brightbox-image> mounting Nix store...
brightbox-image> mounting host's temporary directory...
brightbox-image> starting stage 2 (/nix/store/2y16j5gvy0d552alr25x4pyvqr970abk-vm-run-stage2)
brightbox-image> Model: Virtio Block Device (virtblk)
brightbox-image> Disk /dev/vda: 21.5GB
brightbox-image> Sector size (logical/physical): 512B/512B
brightbox-image> Partition Table: msdos
brightbox-image> Disk Flags:
brightbox-image> Number  Start   End     Size    Type     File system  Flags
brightbox-image>  1      1049kB  20.0GB  20.0GB  primary
brightbox-image> mke2fs 1.47.0 (5-Feb-2023)
brightbox-image> Discarding device blocks: done
brightbox-image> Creating filesystem with 4882432 4k blocks and 1220608 inodes
brightbox-image> Filesystem UUID: e1072d7b-9ecd-4e29-ab1c-31a03d508711
brightbox-image> Superblock backups stored on blocks:
brightbox-image>        32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208,
brightbox-image>        4096000
brightbox-image> Allocating group tables: done
brightbox-image> Writing inode tables: done
brightbox-image> Creating journal (32768 blocks): done
brightbox-image> Writing superblocks and filesystem accounting information: done
brightbox-image> tune2fs 1.47.0 (5-Feb-2023)
brightbox-image> Setting maximal mount count to -1
brightbox-image> Setting interval between checks to 0 seconds
brightbox-image> copying everything (will take a while)...
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/Unicode/Collate/CJK': Cannot allocaty
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/Unicode/Collate/Locale': Cannot alloy
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/overload': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/pod': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/unicore': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/version': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/warnings': Cannot allocate memory
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi': Cannot ay
brightbox-image> cp: cannot access '/nix/store/fngs03y9m8zh8vfk69ra8qdvaql07hgd-perl-5.38.2/lib/perl5/site_perl': Cannot allocate memory
```

After seeing this result, I am just going to remove it since it's
bitrotted. Clearly nobody can be relying on it because it doesn't build
at all in a way that implies it has probably been broken for years. I am
pretty sure another cloud provider's image builder can be used if you
want to do brightbox, this one definitely doesn't look at all special.
---
 .../virtualisation/brightbox-config.nix       |   5 -
 .../virtualisation/brightbox-image.nix        | 166 ------------------
 2 files changed, 171 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/brightbox-config.nix
 delete mode 100644 nixos/modules/virtualisation/brightbox-image.nix

diff --git a/nixos/modules/virtualisation/brightbox-config.nix b/nixos/modules/virtualisation/brightbox-config.nix
deleted file mode 100644
index 0a018e4cd695..000000000000
--- a/nixos/modules/virtualisation/brightbox-config.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ modulesPath, ... }:
-
-{
-  imports = [ "${modulesPath}/virtualisation/brightbox-image.nix" ];
-}
diff --git a/nixos/modules/virtualisation/brightbox-image.nix b/nixos/modules/virtualisation/brightbox-image.nix
deleted file mode 100644
index 15f8fd6d8f7d..000000000000
--- a/nixos/modules/virtualisation/brightbox-image.nix
+++ /dev/null
@@ -1,166 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  diskSize = "20G";
-in
-{
-  imports = [ ../profiles/headless.nix ../profiles/qemu-guest.nix ];
-
-  system.build.brightboxImage =
-    pkgs.vmTools.runInLinuxVM (
-      pkgs.runCommand "brightbox-image"
-        { preVM =
-            ''
-              mkdir $out
-              diskImage=$out/$diskImageBase
-              truncate $diskImage --size ${diskSize}
-              mv closure xchg/
-            '';
-
-          postVM =
-            ''
-              PATH=$PATH:${lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
-              pushd $out
-              ${pkgs.qemu_kvm}/bin/qemu-img convert -c -O qcow2 $diskImageBase nixos.qcow2
-              rm $diskImageBase
-              popd
-            '';
-          diskImageBase = "nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.raw";
-          buildInputs = [ pkgs.util-linux pkgs.perl ];
-          exportReferencesGraph =
-            [ "closure" config.system.build.toplevel ];
-        }
-        ''
-          # Create partition table
-          ${pkgs.parted}/sbin/parted --script /dev/vda mklabel msdos
-          ${pkgs.parted}/sbin/parted --script /dev/vda mkpart primary ext4 1 ${diskSize}
-          ${pkgs.parted}/sbin/parted --script /dev/vda print
-          . /sys/class/block/vda1/uevent
-          mknod /dev/vda1 b $MAJOR $MINOR
-
-          # Create an empty filesystem and mount it.
-          ${pkgs.e2fsprogs}/sbin/mkfs.ext4 -L nixos /dev/vda1
-          ${pkgs.e2fsprogs}/sbin/tune2fs -c 0 -i 0 /dev/vda1
-
-          mkdir /mnt
-          mount /dev/vda1 /mnt
-
-          # The initrd expects these directories to exist.
-          mkdir /mnt/dev /mnt/proc /mnt/sys
-
-          mount --bind /proc /mnt/proc
-          mount --bind /dev /mnt/dev
-          mount --bind /sys /mnt/sys
-
-          # Copy all paths in the closure to the filesystem.
-          storePaths=$(perl ${pkgs.pathsFromGraph} /tmp/xchg/closure)
-
-          mkdir -p /mnt/nix/store
-          echo "copying everything (will take a while)..."
-          cp -prd $storePaths /mnt/nix/store/
-
-          # Register the paths in the Nix database.
-          printRegistration=1 perl ${pkgs.pathsFromGraph} /tmp/xchg/closure | \
-              chroot /mnt ${config.nix.package.out}/bin/nix-store --load-db --option build-users-group ""
-
-          # Create the system profile to allow nixos-rebuild to work.
-          chroot /mnt ${config.nix.package.out}/bin/nix-env \
-              -p /nix/var/nix/profiles/system --set ${config.system.build.toplevel} \
-              --option build-users-group ""
-
-          # `nixos-rebuild' requires an /etc/NIXOS.
-          mkdir -p /mnt/etc
-          touch /mnt/etc/NIXOS
-
-          # `switch-to-configuration' requires a /bin/sh
-          mkdir -p /mnt/bin
-          ln -s ${config.system.build.binsh}/bin/sh /mnt/bin/sh
-
-          # Install a configuration.nix.
-          mkdir -p /mnt/etc/nixos /mnt/boot/grub
-          cp ${./brightbox-config.nix} /mnt/etc/nixos/configuration.nix
-
-          # Generate the GRUB menu.
-          ln -s vda /dev/sda
-          chroot /mnt ${config.system.build.toplevel}/bin/switch-to-configuration boot
-
-          umount /mnt/proc /mnt/dev /mnt/sys
-          umount /mnt
-        ''
-    );
-
-  fileSystems."/".label = "nixos";
-
-  # Generate a GRUB menu.  Amazon's pv-grub uses this to boot our kernel/initrd.
-  boot.loader.grub.device = "/dev/vda";
-  boot.loader.timeout = 0;
-
-  # Don't put old configurations in the GRUB menu.  The user has no
-  # way to select them anyway.
-  boot.loader.grub.configurationLimit = 0;
-
-  # Allow root logins only using the SSH key that the user specified
-  # at instance creation time.
-  services.openssh.enable = true;
-  services.openssh.settings.PermitRootLogin = "prohibit-password";
-
-  # Force getting the hostname from Google Compute.
-  networking.hostName = mkDefault "";
-
-  # Always include cryptsetup so that NixOps can use it.
-  environment.systemPackages = [ pkgs.cryptsetup ];
-
-  systemd.services.fetch-ec2-data =
-    { description = "Fetch EC2 Data";
-
-      wantedBy = [ "multi-user.target" "sshd.service" ];
-      before = [ "sshd.service" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-
-      path = [ pkgs.wget pkgs.iproute2 ];
-
-      script =
-        ''
-          wget="wget -q --retry-connrefused -O -"
-
-          ${optionalString (config.networking.hostName == "") ''
-            echo "setting host name..."
-            ${pkgs.nettools}/bin/hostname $($wget http://169.254.169.254/latest/meta-data/hostname)
-          ''}
-
-          # Don't download the SSH key if it has already been injected
-          # into the image (a Nova feature).
-          if ! [ -e /root/.ssh/authorized_keys ]; then
-              echo "obtaining SSH key..."
-              mkdir -m 0700 -p /root/.ssh
-              $wget http://169.254.169.254/latest/meta-data/public-keys/0/openssh-key > /root/key.pub
-              if [ $? -eq 0 -a -e /root/key.pub ]; then
-                  if ! grep -q -f /root/key.pub /root/.ssh/authorized_keys; then
-                      cat /root/key.pub >> /root/.ssh/authorized_keys
-                      echo "new key added to authorized_keys"
-                  fi
-                  chmod 600 /root/.ssh/authorized_keys
-                  rm -f /root/key.pub
-              fi
-          fi
-
-          # Extract the intended SSH host key for this machine from
-          # the supplied user data, if available.  Otherwise sshd will
-          # generate one normally.
-          $wget http://169.254.169.254/2011-01-01/user-data > /root/user-data || true
-          key="$(sed 's/|/\n/g; s/SSH_HOST_DSA_KEY://; t; d' /root/user-data)"
-          key_pub="$(sed 's/SSH_HOST_DSA_KEY_PUB://; t; d' /root/user-data)"
-          if [ -n "$key" -a -n "$key_pub" -a ! -e /etc/ssh/ssh_host_dsa_key ]; then
-              mkdir -m 0755 -p /etc/ssh
-              (umask 077; echo "$key" > /etc/ssh/ssh_host_dsa_key)
-              echo "$key_pub" > /etc/ssh/ssh_host_dsa_key.pub
-          fi
-        '';
-
-      serviceConfig.Type = "oneshot";
-      serviceConfig.RemainAfterExit = true;
-    };
-
-}
