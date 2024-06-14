From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 14 Jun 2024 22:27:58 +0000
Message-ID: <307068.c2168839692@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2168839692
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds in-tree but not when overlayed in my nixos configuration.

```
✦ ❯ doas nixos-rebuild switch                                                                                                                                                                                                                                                                                      
doas (codebam@nixos-desktop) password:                                                                                                                                                                                                                                                                             
warning: Git tree '/home/codebam/git/nixos' is dirty                                                                                                                                                                                                                                                               
building the system configuration...                                                                                                                                                                                                                                                                               
warning: Git tree '/home/codebam/git/nixos' is dirty                                                                                                                                                                                                                                                               
error: builder for '/nix/store/6c2nir0bnmlc3zfcqfnl4impdmd9ijx1-libusb-1.0.27.drv' failed with exit code 1;                                                                                                                                                                                                        
       last 10 log lines:                                                                                                                                                                                                                                                                                          
       > checking for nfds_t... yes                                                                                                                                                                                                                                                                                
       > checking for pipe2... yes                                                                                                                                                                                                                                                                                 
       > checking if gcc recognizes -pthread... yes                                                                                                                                                                                                                                                                
       > checking for library containing pthread_create... none required
       > checking whether __atomic_load_n is supported... yes
       > checking for library containing clock_gettime... none required
       > checking for pthread_setname_np... yes
       > checking for libudev.h... yes
       > checking for udev_new in -ludev... no
       > configure: error: udev support requested but libudev not installed
       For full logs, run 'nix log /nix/store/6c2nir0bnmlc3zfcqfnl4impdmd9ijx1-libusb-1.0.27.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-dbus-1.14.10.drv-1': Directory not empty
error: 1 dependencies of derivation '/nix/store/wwc9gq8225z6bpzmf090v4zkivif4fqj-pipewire-1.0.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b2g8h0g7sxmhg7nff75acp56miyclvsf-etc-alsa-conf.d-49-pipewire-modules.conf.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-emacs-29.3.drv-1/source': Directory not empty
error: 1 dependencies of derivation '/nix/store/kx6sr5lbsr4qx4c1p42dclnnl9rq3d95-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-libgphoto2-2.5.31.drv-0/source': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-libnvme-1.9.drv-0/source/build/doc': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-texinfo-interactive-7.0.3.drv-0/texinfo-7.0.3': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-avahi-0.8.drv-0/avahi-0.8': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-openldap-2.6.7.drv-0/openldap-2.6.7': Directory not empty
error: 1 dependencies of derivation '/nix/store/g0c9af2wkv8d8i7lpjp86j69dqy3kl59-nixos-system-nixos-desktop-24.11.20240614.1740b0f.drv' failed to build
```
