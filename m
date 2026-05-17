From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildFHSEnv` should set `SHELL`
Date: Sun, 17 May 2026 17:46:18 +0000
Message-ID: <311432.c4471896073@nixpkgs.nixlore.dev>
In-Reply-To: <311432@nixpkgs.nixlore.dev>
References: <311432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311432#issuecomment-4471896073
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue, almost made a forum post but found a workaround. I just didn't use a fhs environment because that was buggy (for the actual chroot). And you don't need the rest of the environment in the chroot in this case anyway. See this nix flake for what I did to workaround:

LFS flake
```
{
  description = "A very basic lfs flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            (writeShellScriptBin "chrootEnter" ''
              nix develop .#chroot
            '')
            (writeShellScriptBin "hostEnter" ''
              sudo su lfs -c "cd /mnt && ${self.devShells.x86_64-linux.host}/bin/host"
            '')
          ];

          shellHook = ''
            cleanup() {
              sudo umount -v /mnt/home
              sudo swapoff /dev/sda4
              sudo umount -v /mnt/boot/efi
              sudo umount -v /mnt/boot
              sudo umount -v /mnt
            }

            trap cleanup SIGINT
            trap cleanup SIGTERM
            trap cleanup EXIT

            if find /mnt -mindepth 1 -maxdepth 1 | read; then
              cleanup
              if find /mnt -mindepth 1 -maxdepth 1 | read; then
                exit 1
              fi
            fi

            sudo mount -v /dev/sda5 /mnt
            sudo mount -v /dev/sda2 /mnt/boot
            sudo mount -v /dev/sda3 /mnt/boot/efi
            sudo swapon /dev/sda4
            sudo mount -v /dev/sda6 /mnt/home

            export LFS=/mnt
            umask 022

            echo "Mounted /dev/sda on /mnt"
            echo "hostEnter or chrootEnter to begin development!"
          '';
        };
        host = (
          pkgs.buildFHSEnv {
            name = "host";

            targetPkgs =
              pkgs:
              (with pkgs; [
                # Needed for editing/utilities
                vim
                # According to host system requirements
                bash
                binutils
                bison
                coreutils
                diffutils
                findutils
                gawk
                gcc
                gnugrep
                gzip
                m4
                gnumake
                patch
                perl
                python3
                gnused
                gnutar
                texinfo
                xz
                # Also needed for unix 98 PTY
                util-linux
              ]);

            nativeBuildDependencies = with pkgs; [
              util-linux
            ];

            extraBuildCommands = "";

            runScript = "/bin/bash -l";
          }
        );
        chroot = pkgs.mkShellNoCC {
          shellHook = ''
            cleanup() {
              sudo umount -v $LFS/dev/shm

              sudo umount -v $LFS/proc
              sudo umount -v $LFS/sys
              sudo umount -v $LFS/run

              sudo umount -v $LFS/dev/pts

              sudo umount -v $LFS/dev
            }

            trap cleanup SIGINT
            trap cleanup SIGTERM
            trap cleanup EXIT

            if find /mnt/dev -mindepth 1 -maxdepth 1 | read; then
                cleanup
              if find /mnt/dev -mindepth 1 -maxdepth 1 | read; then
                exit 1
              fi
            fi

            sudo mount -v --bind /dev $LFS/dev

            sudo mount -vt devpts devpts -o gid=5,mode=0620 $LFS/dev/pts

            sudo mount -vt proc proc $LFS/proc
            sudo mount -vt sysfs sysfs $LFS/sys
            sudo mount -vt tmpfs tmpfs $LFS/run

            if [ -h $LFS/dev/shm ]; then
              sudo install -v -d -m 1777 $LFS$(realpath /dev/shm)
            else
              sudo mount -vt tmpfs -o nosuid,nodev tmpfs $LFS/dev/shm
            fi

            echo "Mounted virtual filesystems"

            # TERM needs to be set to linux for clear and some tests to work
            sudo chroot "$LFS" /usr/bin/env -i   \
                HOME=/root                  \
                TERM="linux"                \
                PS1='\033[31;42;1m(lfs chroot) \u:\w\$\033[0m ' \
                PATH=/usr/bin:/usr/sbin     \
                MAKEFLAGS="-j$(nproc)"      \
                TESTSUITEFLAGS="-j$(nproc)" \
                /bin/bash --login

            exit
          '';
        };
      };
    };
}

```
I imagine this is sort of a niche edge case, but a manual chroot should be possible in a fhs environment IMO. Chroot is something you can do on basically every Linux environment, and FHS is supposed to be emulating a typical Linux environment, albeit reproducible.
